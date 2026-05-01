#!/system/bin/sh

# Stop performance daemons
stop perfd
stop vendor.perf-hal-1-0
stop vendor.perf-hal-2-0

# Efficiency cluster (3 cores)
chmod 666 /sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq
echo 1497600 > /sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq
chmod 444 /sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq

# Performance cluster (4 cores)
chmod 666 /sys/devices/system/cpu/cpufreq/policy3/scaling_max_freq
echo 1958400 > /sys/devices/system/cpu/cpufreq/policy3/scaling_max_freq
chmod 444 /sys/devices/system/cpu/cpufreq/policy3/scaling_max_freq

# Prime core (1 core)
chmod 666 /sys/devices/system/cpu/cpufreq/policy7/scaling_max_freq
echo 2054400 > /sys/devices/system/cpu/cpufreq/policy7/scaling_max_freq
chmod 444 /sys/devices/system/cpu/cpufreq/policy7/scaling_max_freq