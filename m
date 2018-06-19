From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable schedutil cpufreq governor in default kernel builds?
Date: Tue, 19 Jun 2018 14:02:59 +0000
Message-ID: <41003.c398410106@nixpkgs.nixlore.dev>
In-Reply-To: <41003@nixpkgs.nixlore.dev>
References: <41003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41003#issuecomment-398410106
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I am either brain-farting or missing something...

Even if I add 
```
CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL=y
CONFIG_CPU_FREQ_GOV_SCHEDUTIL=y
```
and unset `CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE`.
I get this:

```
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors
performance powersave
```

```
systemctl status cpufreq.service                                                                                                                                             130 ↵
● cpufreq.service - CPU Frequency Governor Setup
   Loaded: loaded (/nix/store/39lp4azgkj7w5wrq88vdhz0m2kzryns8-unit-cpufreq.service/cpufreq.service; enabled; vendor preset: enabled)
   Active: active (exited) since Tue 2018-06-19 09:57:22 EDT; 1min 40s ago
  Process: 794 ExecStart=/nix/store/fbmwxflap8nicq07j7a0s2h4rdvdnlzw-cpupower-4.14.50/bin/cpupower frequency-set -g schedutil (code=exited, status=237/KEYRING)
 Main PID: 794 (code=exited, status=237/KEYRING)

Jun 19 09:57:22 nixus-desktop systemd[1]: Starting CPU Frequency Governor Setup...
Jun 19 09:57:22 nixus-desktop cpupower[794]: Setting cpu: 0
Jun 19 09:57:22 nixus-desktop cpupower[794]: Error setting new values. Common errors:
Jun 19 09:57:22 nixus-desktop cpupower[794]: - Do you have proper administration rights? (super-user?)
Jun 19 09:57:22 nixus-desktop cpupower[794]: - Is the governor you requested available and modprobed?
Jun 19 09:57:22 nixus-desktop cpupower[794]: - Trying to set an invalid policy?
Jun 19 09:57:22 nixus-desktop cpupower[794]: - Trying to set a specific frequency, but userspace governor is not available,
Jun 19 09:57:22 nixus-desktop cpupower[794]:    for example because of hardware which cannot be set to a specific frequency
Jun 19 09:57:22 nixus-desktop cpupower[794]:    or because the userspace governor isn't loaded?
Jun 19 09:57:22 nixus-desktop systemd[1]: Started CPU Frequency Governor Setup.
```

Can anybody else try this out?
Also, we will need to make this a PR that needs to be discussed.
As per https://cateee.net/lkddb/web-lkddb/CPU_FREQ_GOV_SCHEDUTIL.html the option is no longer a tristate, so we would need to change NixOS' default scheduler from `performance`. I don't think that is much of an issue but needs to be discussed (after we get this working in the first place :D)
