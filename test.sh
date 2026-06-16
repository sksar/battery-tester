#!/bin/bash

SERIAL=$(system_profiler SPHardwareDataType | awk '/Serial Number/ {print $4}')
TS=$(date +'%Y.%m.%d-%H%M')
FILE="log-$SERIAL-$TS.txt"
START=$(date +%s)

gap() {
  echo ""
}

line() {
  echo "=================================================================================="
}

init() {
  echo "Battery Monitoring Log - Started $(date "+%Y-%m-%d %H:%M:%S")"
  echo "Copyright SarInfocom - contact@sarinfocom.com"
  gap

  line
  echo "=== SYSTEM INFORMATION ==="
  line
  gap

  echo "macOS Version: $(sw_vers -productVersion)"
  echo "Build: $(sw_vers -buildVersion)"
  gap
  system_profiler SPHardwareDataType
  gap
  system_profiler SPDisplaysDataType
  gap

  line
  echo "=== BATTERY INFORMATION ==="
  line
  gap

  system_profiler SPPowerDataType
  gap

  line
  echo "=== STARTING LOG ==="
  line
  gap
}

# Create File
init > "$FILE"

# Start Logging
while true
do
  TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
  CURRENT=$(date +%s)
  ELAPSED=$((CURRENT - START))

  HOURS=$((ELAPSED / 3600))
  MINUTES=$(((ELAPSED % 3600) / 60))
  SECONDS=$((ELAPSED % 60))

  {
    echo "[$TIMESTAMP]"
    pmset -g batt
    echo "Running Time: ${HOURS}h ${MINUTES}m ${SECONDS}s"
    echo ""
  } >> "$FILE"

  echo "Running Time: ${HOURS}h ${MINUTES}m ${SECONDS}s"

  sleep 60
done