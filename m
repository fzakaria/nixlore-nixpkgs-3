From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Powertop no longer shows cpufreq_stats ( CPU_FREQ_STATS is turned off in kernel )
Date: Wed, 20 Feb 2019 19:42:42 +0000
Message-ID: <56102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56102
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Powertop service doesn't load with systemd

### Steps to reproduce

Enable the powertop service in your nixos config

```
  powerManagement.enable = true;
  powerManagement.powertop.enable = true;
```

## Technical details

After powertop tries to load (& fails) you can see why:

```
➜ sudo -i journalctl -xe|grep -i cpufreq_stats
[sudo] password for tim: 
Feb 20 11:26:58 deneb powertop[1068]: modprobe cpufreq_stats failedLoaded 0 prior measurements
Feb 20 11:28:02 deneb powertop[2898]: modprobe cpufreq_stats failedLoaded 0 prior measurements
Feb 20 11:28:45 deneb sudo[3153]:      tim : TTY=pts/0 ; PWD=/home/tim ; USER=root ; COMMAND=/run/current-system/sw/bin/modprobe cpufreq_stats
Feb 20 11:35:55 deneb sudo[5938]:      tim : TTY=pts/0 ; PWD=/home/tim ; USER=root ; COMMAND=/run/current-system/sw/bin/modprobe cpufreq_stats

➜ zcat /proc/config.gz|grep -i CONFIG_CPU_FREQ
CONFIG_CPU_FREQ=y
CONFIG_CPU_FREQ_GOV_ATTR_SET=y
CONFIG_CPU_FREQ_GOV_COMMON=y
# CONFIG_CPU_FREQ_STAT is not set
CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
# CONFIG_CPU_FREQ_DEFAULT_GOV_POWERSAVE is not set
# CONFIG_CPU_FREQ_DEFAULT_GOV_USERSPACE is not set
# CONFIG_CPU_FREQ_DEFAULT_GOV_ONDEMAND is not set
# CONFIG_CPU_FREQ_DEFAULT_GOV_CONSERVATIVE is not set
# CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL is not set
CONFIG_CPU_FREQ_GOV_PERFORMANCE=y
CONFIG_CPU_FREQ_GOV_POWERSAVE=m
CONFIG_CPU_FREQ_GOV_USERSPACE=m
CONFIG_CPU_FREQ_GOV_ONDEMAND=m
CONFIG_CPU_FREQ_GOV_CONSERVATIVE=m
CONFIG_CPU_FREQ_GOV_SCHEDUTIL=y
```
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56102
