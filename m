From: "nulluminare" <nulluminare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS hangs on shutdown
Date: Mon, 23 Jul 2018 17:11:56 +0000
Message-ID: <44021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44021
X-GitHub-Login: nulluminare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
OS hangs on shutdown forever. 
Same result for `shutdown` and `poweroff` 
The only way to turn the machine off is to press and hold power key.

Result of `poweroff` (few last messages) :
```
[ OK ] Reached target Unmount All Filesystems.
       Starting mdadm-shutdown.service…
[ OK ] Reached target Final Step. 
       Starting Power-Off...
```
Result of `shutdown now` (few last messages) :
```
[ OK ] Reached target Unmount All Filesystems.
       Starting mdadm-shutdown.service…
[ OK ] Reached target Final Step.
       Starting Power-Off...
[ OK ] Started mdadm-shutdown.service.
```
Nothing happens for about 10 minutes, I just press and hold power key. 
Result of `journalctl -n 10 -b -1` after `poweroff`:
```
systemd[1]: Deactivated swap /dev/disk/by-uuid/c1cadba7-8393-4a2c-bdcb-011b854775a4.
systemd[1]: Reached target Unmount All Filesystems.
systemd[1]: Reached target Final Step.
systemd[1]: Starting mdadm-shutdown.service…
systemd[1]: Shutting down.
kernel: systemd-shutdow: 36 output lines suppressed due to ratelimiting
systemd-shutdown[1]: Syncing filesystems and block devices.
systemd-shutdown[1]: Sending SIGTERM to remaining processes...
systemd-journald[399]: Journal stopped 
```

However `halt` works fine:
```
[ OK ] Reached target Final Step.
       Starting Halt...
[ OK ] Started mdadm-shutdown.service.
[24.191204] reboot: System halted
```
Rebooting with `reboot` turns everything off but after bootloader screen (with configuration options) nothing happens (black screen).

### Steps to reproduce
Install NixOS with default configure.nix 
Try `shutdown` or `poweroff`


## Technical details
```
system:          x86_64-linux
host os:         Linux 4.14.52, NixOS, 18.03.132797.0a70d65fd47 (Impala)
multi-user?:     no
sandbox:         yes
version:         nix-env (Nix) 2.0.4
nixpkgs:         /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```
Machine: old Acer Aspire 5560

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44021
