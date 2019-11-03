From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iMac don't resume from suspend
Date: Sun, 03 Nov 2019 20:17:24 +0000
Message-ID: <72741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72741
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I suspended the iMac this morning. Now i want to use it again and pressed the power button. The machine powers up, the HDD and fan is spinning, but the screen stays black, the mouse and keyboard get no power and it is not reachable by network (ping).

Also the syslog shows no records for that time after i shut it down hard and restarted.

```
Nov 03 08:59:54 imac kernel: PM: suspend entry (deep)
-- Reboot --
Nov 03 20:22:08 imac kernel: microcode: microcode updated early to revision 0xa, date = 2018-05-08
Nov 03 20:22:08 imac kernel: Linux version 4.19.81 (nixbld@localhost) (gcc version 8.3.0 (GCC)) #1-NixOS SMP Tue Oct 29 08:20:09 UTC 2019
```

**To Reproduce**
Steps to reproduce the behavior:
1. suspend
2. try to resume

**Expected behavior**
System resumes where i suspended it like on other machines.

**Additional context**
It only happens on this hardware, so it might be a hardware related issue.

I had it before with NixOS 19.03. I think it's not always reproducible.

I'm using the Pantheon desktop.

Config.: https://github.com/davidak/nixos-config/blob/master/machines/imac/configuration.nix

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixos-hardware, nixos-unstable-20.03pre199897.471869c9185"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
[root@imac:~]# neofetch --off
...
Host: iMac11,3 1.0 
CPU: Intel i7 870 (8) @ 2.927GHz 
GPU: AMD ATI Mobility Radeon HD 5850 
Memory: 1184MiB / 16035MiB 
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72741
