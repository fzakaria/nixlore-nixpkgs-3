From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB install failure on recent master
Date: Thu, 12 Jan 2017 09:16:26 +0000
Message-ID: <21830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21830
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A `nixos-rebuild switch` ends with the following:
```
building path(s) ‘/nix/store/1vwmbbk863daaph4s3j3yi0mappxk19k-nixos-system-andromedae-17.03.git
.6e2d15c’
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x14866f0] dtree
 [0x14867d0] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x1486930] dtree
 [0x148bd50] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x1486930] dtree
 [0x148bd50] dtree
Internal error: Unreleased memory pool(s) found.
You have a memory leak (not released memory pool):
 [0x1486930] dtree
 [0x148bd50] dtree
Internal error: Unreleased memory pool(s) found.
/nix/store/1wgbs2w2qq4zr7rl57lll605lj35wshm-grub-2.x-2015-11-16/sbin/grub-install: error: attempt to install to encrypted disk without cryptodisk enabled. Set `GRUB_ENABLE_CRYPTODISK=y' in file `/nix/store/1wgbs2w2qq4zr7rl57lll605lj35wshm-grub-2.x-2015-11-16/etc/default/grub'.
/nix/store/n6f6r34ni21zyj4xddw72bci4klk81j8-install-grub.pl: installation of GRUB on /dev/sda failed
warning: error(s) occurred while switching to the new configuration
```
### Steps to reproduce
1. nixpkgs commit `4488203d0c01671ef2b73e858c316865953bb3c0`
2. nixos-rebuild switch

## Technical details

* System: NixOS: 17.03.git.4488203
* Nix version:nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03.git.4488203d0c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21830
