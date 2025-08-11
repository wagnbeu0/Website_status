#!/bin/bash
# Create a file websites.txt which containes the URL, one URL per line

function check {
   (
   wget -q --spider $1
   retval="$?"
   if [ $retval -ne 0 ]
   then
      echo "Site is offline"
      echo "Site $1 is offline" | mailx -s "Site $1 is offline" linux@ben-wagner.de
   else
      echo "Site is online"
   fi
   )
}


filename='websites.txt'
echo Start
while read p; do
    echo Check "$p"
    check $p
    done < "$filename"
