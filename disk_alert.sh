#!/bin/bash

LIMIT=80
TO="ujjwalsharmanet@gmail.com"

ALERTS=$(df -P / /mnt/c | awk -v limit="$LIMIT" 'NR>1 && $5+0>limit {print $6 " is " $5 " full"}')

if [ -n "$ALERTS" ]; then
	printf 'To:%s\nSubject: Disk alert on %s\n\n%s\n' "$TO" "$(hostname)" "$ALERTS" | msmtp "$TO"

fi
