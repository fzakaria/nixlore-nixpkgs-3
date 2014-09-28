From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/install-grub.pl: handle being given a partition device file
Date: Sun, 28 Sep 2014 18:26:41 +0000
Message-ID: <4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4310
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the "boot.loader.grub.device" config option points to a hard disk
partition device file (e.g. /dev/disk/by-label/nixos, which is a symlink
to /dev/sda1), installing grub fails like this:

$ sudo nixos-rebuild switch
[...]
installing the GRUB 2 boot loader on /dev/disk/by-label/nixos...
Installing for i386-pc platform.
.../sbin/grub-install: warning: File system `ext2' doesn't support embedding.
.../sbin/grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..
.../sbin/grub-install: error: will not proceed with blocklists.
/nix/store/HASH-install-grub.pl: installation of GRUB on /dev/disk/by-label/nixos failed

(Grub doesn't differentiate between the various ext2/3/4 variants here
and prints ext2 even for ext4 filesystem.)

This patch makes install-grub.pl strip off numbers in the device file,
so that even if a /dev/sda1 path is given, it is converted to /dev/sda
before passing it on to grub-install.

This enables using human friendly "by-label" device files, and allows
using the same setting for boot.loader.grub.device and
fileSystems."/".device.

Alternatives to using "by-label" device files are:

1) Names like /dev/sda. Downside: unstable, name may change after a reboot.

2) Specify /disk/by-id/\* names. This namespace has both partitions and
   raw disk nodes, unlike the "by-label" namespace. Downside: ugly names
   like "ata-KINGSTON_SH103S3120G_50026B722600AA5F".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4310
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
