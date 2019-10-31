From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Thu, 31 Oct 2019 23:09:28 +0000
Message-ID: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When an md device is used (most likely because two or more block
devices are setup in a *software* RAID configuration) then `mdadm` package is
installed and it's used especially at bootstrap time to *assemble*
these block devices and expose the *md* device.

In the 19.03 even if the version of the tool was the same, there was no
systemd service installed.

In the 19.09 a commit ( #b9b27912 ) explicitly enabled some systemd
service units to be installed, resulting into the `mdmonitor.service`
unit to be installed in the configuration.

The problem with that commit is that the installed unit has a
completely bogus configuration (i.e. not working in a nixos system),
resulting in a system with a degraded configuration.

The installed unit has the following source:
```
# systemctl cat  mdmonitor
# /nix/store/108j7v1j85c97xwxfgvz11zak49h78x5-mdadm-4.1/lib/systemd/system/mdmonitor.service
#  This file is part of mdadm.
#
#  mdadm is free software; you can redistribute it and/or modify it
#  under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.

[Unit]
Description=MD array monitor
DefaultDependencies=no

[Service]
Environment=  MDADM_MONITOR_ARGS=--scan
EnvironmentFile=-/run/sysconfig/mdadm
ExecStartPre=-/usr/lib/mdadm/mdadm_env.sh
ExecStart=/nix/store/108j7v1j85c97xwxfgvz11zak49h78x5-mdadm-4.1/sbin/mdadm --monitor $MDADM_MONITOR_ARGS
```

And the log of the failing service is:
```
mdadm[5723]: mdadm: No mail address or alert command - not monitoring.
systemd[1]: Starting MD array monitor...
systemd[1]: Started MD array monitor.
systemd[1]: mdmonitor.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: mdmonitor.service: Failed with result 'exit-code'.
systemd[1]: Starting MD array monitor...
systemd[6632]: mdmonitor.service: Executable /usr/lib/mdadm/mdadm_env.sh missing, skipping: No such file or directory
systemd[1]: Started MD array monitor.
mdadm[6633]: mdadm: No mail address or alert command - not monitoring.
systemd[1]: mdmonitor.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: mdmonitor.service: Failed with result 'exit-code'.
```

It appears that apart from the clearly wrong path expectancies this
module want some other missing parameters like an email of the person
to contact.


**To Reproduce**
Steps to reproduce the behavior:

Configure a 19.09 system with a RAID device

**Expected behavior**
For the monitoring service to run or for its unit to be missing.

**Metadata**

- system: `"x86_64-linux"`
- host os: `Linux 5.3.8, NixOS, 19.09pre-git (Loris)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3`
- channels(root): `"nixos-18.09.2526.ce0ec21d6cc"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - mdadm
# a list of nixos modules affected by the problem
module:
```

cc: @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72394
