From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove non-cpufreq_* modules since they are loaded by udev
Date: Mon, 14 Jul 2014 02:25:28 +0000
Message-ID: <3267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3267
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my system log:
```
Jul 01 01:07:51 nixos systemd-modules-load[1376]: Failed to insert 'pcc_cpufreq': No such device
Jul 01 02:41:31 nixos systemd-modules-load[1280]: Failed to insert 'pcc_cpufreq': No such device
Jul 01 13:58:41 nixos systemd-modules-load[1280]: Failed to insert 'pcc_cpufreq': No such device
Jul 05 21:55:34 nixos systemd-modules-load[29460]: Failed to insert 'pcc_cpufreq': No such device
<etc.>
Jul 14 01:48:45 nixos systemd-modules-load[1333]: Failed to insert 'pcc_cpufreq': No such device
```
According to [this page](https://wiki.archlinux.org/index.php/CPU_frequency_scaling#CPU_frequency_driver), the device-specific module is loaded on-demand as of kernel 3.4, through some udev-kernel interaction. This is indeed the case on my system. Supposing that other systems are similarly successful in auto-probing, there is no reason to specifically load the modules. According to [the source](http://lxr.free-electrons.com/source/drivers/cpufreq/cpufreq.c#L463) modules such as cpufreq_ondemand should also be loaded, but that doesn't seem to work so I'm leaving it in.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3267
base-commit: d8a46149ebe162a9f7aa95a652ed8affa0ec0829
