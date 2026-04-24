#!/bin/zsh

echo "================================"
echo "   SYSTEM HEALTH REPORT"
echo "   $(date)"
echo "================================"
echo ""

echo "--- SYSTEM INFO ---"
echo "Hostname:     $(hostname)"
echo "Logged in as: $(whoami)"
echo "Shell:        $SHELL"
echo ""

echo "--- DISK USAGE ---"
df -h /
echo ""

echo "--- MEMORY USAGE ---"
vm_stat | grep -E "Pages free|Pages active|Pages inactive"
echo ""

echo "--- TOP 5 PROCESSES BY CPU ---"
ps aux | sort -rk 3 | head -5
echo ""

echo "--- NETWORK ---"
echo "Public IP: $(curl -s https://api.ipify.org)"
echo ""

echo "--- OPEN PORTS ---"
netstat -an | grep LISTEN | head -10
echo ""

echo "================================"
echo "   END OF REPORT"
echo "================================"
