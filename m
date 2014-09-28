From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/install-grub.pl: handle being given a partition device file
Date: Sun, 28 Sep 2014 18:26:42 +0000
Message-ID: <4310.patch.3007e2aeda25@nixpkgs.nixlore.dev>
In-Reply-To: <4310@nixpkgs.nixlore.dev>
References: <4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4310/commits/3007e2aeda25d3ab4d1bc001f1f7968f6b837134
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

2) Specify /disk/by-id/* names. This namespace has both partitions and
   raw disk nodes, unlike the "by-label" namespace. Downside: ugly names
   like "ata-KINGSTON_SH103S3120G_50026B722600AA5F".
---
 nixos/modules/system/boot/loader/grub/install-grub.pl | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 981b60c004c2..df3d3daa6c53 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -408,8 +408,10 @@ if (($ENV{'NIXOS_INSTALL_GRUB'} // "") eq "1" || get("fullVersion") ne $prevVers
     foreach my $dev ($dom->findnodes('/expr/attrs/attr[@name = "devices"]/list/string/@value')) {
         $dev = $dev->findvalue(".") or die;
         next if $dev eq "nodev";
-        print STDERR "installing the GRUB $grubVersion boot loader on $dev...\n";
-        system("$grub/sbin/grub-install", "--recheck", Cwd::abs_path($dev)) == 0
+        my $realdev = Cwd::abs_path($dev);
+        $realdev =~ s/\d+//;
+        print STDERR "installing the GRUB $grubVersion boot loader on $dev => $realdev...\n";
+        system("$grub/sbin/grub-install", "--recheck", $realdev) == 0
             or die "$0: installation of GRUB on $dev failed\n";
     }
     writeFile("/boot/grub/version", get("fullVersion"));
