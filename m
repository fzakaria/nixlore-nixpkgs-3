From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix on BananaPi M1: Failing to build packages
Date: Sun, 02 Jul 2017 15:24:55 +0000
Message-ID: <27052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27052
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I successfully build `Nix` on `ARMBIAN 5.25 stable` but cannot build any packages, as `Nix` complains about `No space left on device` while unpacking `linux`.

### Things I already tried:

#### df -h
```
udev            434M     0  434M   0% /dev
tmpfs            88M  2.9M   85M   4% /run
/dev/mmcblk0p1   15G  4.3G   10G  30% /
tmpfs           437M  140K  437M   1% /dev/shm
tmpfs           5.0M  4.0K  5.0M   1% /run/lock
tmpfs           437M     0  437M   0% /sys/fs/cgroup
tmpfs           437M  8.0K  437M   1% /tmp
log2ram          50M  3.3M   47M   7% /var/log
tmpfs            88M  8.0K   88M   1% /run/user/1000
tmpfs            88M     0   88M   0% /run/user/0
```
Plenty of space left.

#### df -hi
```
Filesystem     Inodes IUsed IFree IUse% Mounted on
udev             109K   410  109K    1% /dev
tmpfs            110K   520  109K    1% /run
/dev/mmcblk0p1   927K  181K  747K   20% /
tmpfs            110K     4  110K    1% /dev/shm
tmpfs            110K     3  110K    1% /run/lock
tmpfs            110K    11  110K    1% /sys/fs/cgroup
tmpfs            110K    14  110K    1% /tmp
log2ram          110K    40  110K    1% /var/log
tmpfs            110K    10  110K    1% /run/user/1000
tmpfs            110K     4  110K    1% /run/user/0
```
Plenty of Inodes left.

#### Disabling `dir_index` on `ext4` filesystem

Due to [this](http://blog.merovius.de/2013/10/20/ext4-mysterious-no-space-left-on.html), the `dir_index` option can become a problem on `ext4` filesystems with large amounts of files due to possible hash collisions. I disabled that and my filesystem now looks like this:
```
$ tune2fs -l /dev/mmcblk0p1
tune2fs 1.42.13 (17-May-2015)
Filesystem volume name:   <none>
Last mounted on:          /
Filesystem UUID:          47d96e62-a629-4732-a497-1bad7ec7effe
Filesystem magic number:  0xEF53
Filesystem revision #:    1 (dynamic)
Filesystem features:      has_journal ext_attr resize_inode filetype needs_recovery extent flex_bg sparse_super large_file huge_file uninit_bg dir_nlink extra_isize
Filesystem flags:         signed_directory_hash
Default mount options:    journal_data_writeback user_xattr acl
Filesystem state:         clean
Errors behavior:          Continue
Filesystem OS type:       Linux
Inode count:              949104
Block count:              3811488
Reserved block count:     45159
Free blocks:              2680729
Free inodes:              766101
First block:              0
Block size:               4096
Fragment size:            4096
Reserved GDT blocks:      174
Blocks per group:         32768
Fragments per group:      32768
Inodes per group:         8112
Inode blocks per group:   507
Flex block group size:    16
Filesystem created:       Sun Feb  5 21:34:50 2017
Last mount time:          Sun Jul  2 02:54:04 2017
Last write time:          Thu Jan  1 00:00:04 1970
Mount count:              1
Maximum mount count:      -1
Last checked:             Sun Jul  2 02:55:13 2017
Check interval:           0 (<none>)
Lifetime writes:          5679 MB
Reserved blocks uid:      0 (user root)
Reserved blocks gid:      0 (group root)
First inode:              11
Inode size:               256
Required extra isize:     28
Desired extra isize:      28
Journal inode:            8
Default directory hash:   tea
Directory Hash Seed:      50959d41-ffe0-4799-aadd-1e91eff60c4f
Journal backup:           inode blocks
```
#### Filesystem check

I ran `fsck` against the partition. It showed some warning messages and corrected them, but the problem persists.

### Steps to reproduce

Install `ARMBIAN 5.25 stable` on an BananaPi M1. Build nix. Then try to build the hello package:
```
nix-shell -p hello -I nixpkgs=/root/nixpkgs
```
This results in this (shortened) output: https://pastebin.com/wfmaRT1e

## Technical details

* System:
```
Distributor ID: Ubuntu
Description:    Ubuntu 16.04.1 LTS
Release:        16.04
Codename:       xenial
```
* Nix version: `nix-env (Nix) 1.11`
* Nixpkgs version: `17.03pre-git`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27052
