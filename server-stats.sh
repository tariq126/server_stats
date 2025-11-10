#!/bin/bash

echo "===== SERVER STATS REPORT ====="
echo

echo "--- CPU Usage ---"
top -bn1 | grep "Cpu(s)"

echo
echo "--- Memory Usage ---"
free -m | awk 'NR==2{ printf "Total memory: %d MB\nFree memory: %d MB (%.2f%%)\nUsed memory: %s (%.2f%%)\n", $2, $4, ($4/$2)*100, $3, ($3/$2)*100 }'

echo
echo "--- Disk Usage ---"
df -h | awk 'NR==2{ printf "Total storage size: %s\nUsed storage: %s (%s)\nFree storage: %s (%s)\n", $2, $3, $5, $4, $5 }'

echo
echo "--- Top CPU Processes ---"
ps aux --sort=-%cpu | head -n 6

echo
echo "--- Top Memory Processes ---"
ps aux --sort=-%mem | head -n 6

echo
echo "--- OS Info ---"
cat /etc/os-release | grep PRETTY_NAME

echo
echo "--- Uptime ---"
uptime

echo
echo "===== END OF REPORT ====="
