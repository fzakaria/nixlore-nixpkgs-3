From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot failing since update to linux-4.8 with grsecurity
Date: Thu, 17 Nov 2016 08:24:02 +0000
Message-ID: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I updated my NixOS (w/ grsecurity) installation to latest master today, and in the process caught the kernel version bump from 4.7.10 to 4.8.8.

Since this update, the system no longer boots. I get (forgive any typing errors, this system doesn't have IPMI!):
```
<<< NixOS Stage 1 >>>

Loading module dm_mod...
modprobe: FATAL: Module dm_mod not found in directory /lib/modules/4.8.8-grsec
running udev...
starting device mapper and LVM...
waiting for device /dev/disk/by-uuid/<blah> to appear.................
Time out waiting for device  /dev/disk/by-uuid/<blah>, trying to mount anyway.
mounting /dev/disk/by-uuid/<blah> on /...
mount: mounting  /dev/disk/by-uuid/<blah> on /mnt-root/ failed: No such device

An error occurred in stage 1 of the boot process, which must mount the root filesystem on '/mnt-root' and then start stage 2.
```
Of course, selecting a previous configuration in grub works fine (thanks, NixOS!). So, let me know if there's anything you want me to try on this system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20490
