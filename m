From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Switch to schedutil governor
Date: Thu, 21 Jun 2018 15:05:42 +0000
Message-ID: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since 4.9, the Linux kernel has included the "schedutil" CPU governor (in its current implementation):  https://cateee.net/lkddb/web-lkddb/CPU_FREQ_GOV_SCHEDUTIL.html

This governor adjusts the CPU frequency based on utilization data provided by the scheduler.

Switching to this governor should allow for energy-savings while still making "high-performance" possible.

Closes #41003

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Add these to my config:
```nix
boot.kernelParams = [ "intel_pstate=passive" ];
powerManagement.cpuFreqGovernor = "schedutil";
```
```shell
λ cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor
schedutil
λ cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors
performance schedutil
λ systemctl status cpufreq.service
● cpufreq.service - CPU Frequency Governor Setup
   Loaded: loaded (/nix/store/lzk05z7a3l0gslpsbrmh8qcacmvzw65x-unit-cpufreq.service/cpufreq.service; enabled; vendor preset: enabled)
   Active: active (exited) since Thu 2018-06-21 10:30:01 EDT; 35min ago
  Process: 838 ExecStart=/nix/store/c1zaswjv476fyxdkl78yr6816wnp9qrb-cpupower-4.16.16/bin/cpupower frequency-set -g schedutil (code=exited, status=0/SUCCESS)
 Main PID: 838 (code=exited, status=0/SUCCESS)

Jun 21 10:30:01 nixus-desktop systemd[1]: Starting CPU Frequency Governor Setup...
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 0
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 1
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 2
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 3
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 4
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 5
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 6
Jun 21 10:30:01 nixus-desktop cpupower[838]: Setting cpu: 7
Jun 21 10:30:01 nixus-desktop systemd[1]: Started CPU Frequency Governor Setup.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42330
base-commit: 3813d5dcec27eeb85fd300a18e5342a7e4bf7af3
