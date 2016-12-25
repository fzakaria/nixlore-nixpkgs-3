From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/88] nixos/test/partition: Rewrite for nixpart 1.0
Date: Sun, 25 Dec 2016 06:09:55 +0000
Message-ID: <21403.patch.ea8ae6a822ff@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/ea8ae6a822ffbde4cde66e8fabc4487e750b3d9e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, this is still WIP and subject to change, but it helps to see
whether our storage configuration options actually work out the way we
want.

Still needs a lot of cleanup, especially regarding the -m option, where
I'm not sure whether we should do it with nixpart or write our own
lightweight solution to be built into NixOS.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/partition.nix | 249 ++++++++++++++++++++++++++++++--------
 1 file changed, 200 insertions(+), 49 deletions(-)

diff --git a/nixos/tests/partition.nix b/nixos/tests/partition.nix
index 291d9b278d3b..813a56493ece 100644
--- a/nixos/tests/partition.nix
+++ b/nixos/tests/partition.nix
@@ -3,71 +3,222 @@ import ./make-test.nix ({ pkgs, ... }:
 with pkgs.lib;
 
 let
-  ksExt = pkgs.writeText "ks-ext4" ''
-    clearpart --all --initlabel --drives=vdb
-
-    part /boot --recommended --label=boot --fstype=ext2 --ondisk=vdb
-    part swap --recommended --label=swap --fstype=swap --ondisk=vdb
-    part /nix --size=500 --label=nix --fstype=ext3 --ondisk=vdb
-    part / --recommended --label=root --fstype=ext4 --ondisk=vdb
+  ext = pkgs.writeText "ext.nix" ''
+    {
+      storage = {
+        disk.vdb.clear = true;
+        disk.vdb.initlabel = true;
+
+        partition.boot.size = "100M";
+        partition.boot.targetDevice = "disk.vdb";
+        partition.swap.size = "500M";
+        partition.swap.targetDevice = "disk.vdb";
+        partition.nix.size = "500M";
+        partition.nix.targetDevice = "disk.vdb";
+        partition.root.grow = true;
+        partition.root.targetDevice = "disk.vdb";
+      };
+
+      fileSystems."/boot" = {
+        label = "boot";
+        fsType = "ext2";
+        storage = "partition.boot";
+      };
+
+      fileSystems."/nix" = {
+        label = "nix";
+        fsType = "ext3";
+        storage = "partition.nix";
+      };
+
+      fileSystems."/" = {
+        label = "root";
+        fsType = "ext4";
+        storage = "partition.root";
+      };
+
+      swapDevices = [
+        { label = "swap"; storage = "partition.swap"; }
+      ];
+    }
   '';
 
-  ksBtrfs = pkgs.writeText "ks-btrfs" ''
-    clearpart --all --initlabel --drives=vdb,vdc
-
-    part swap1 --recommended --label=swap1 --fstype=swap --ondisk=vdb
-    part swap2 --recommended --label=swap2 --fstype=swap --ondisk=vdc
+  btrfs = pkgs.writeText "btrfs.nix" ''
+    {
+      storage = {
+        disk.vdb.clear = true;
+        disk.vdb.initlabel = true;
+
+        partition.swap1.size = "500M";
+        partition.swap1.targetDevice = "disk.vdb";
+        partition.btrfs1.grow = true;
+        partition.btrfs1.targetDevice = "disk.vdb";
+
+        disk.vdc.clear = true;
+        disk.vdc.initlabel = true;
+
+        partition.swap2.size = "500M";
+        partition.swap2.targetDevice = "disk.vdc";
+        partition.btrfs2.grow = true;
+        partition.btrfs2.targetDevice = "disk.vdc";
+
+        btrfs.root.data = 0;
+        btrfs.root.metadata = 1;
+        btrfs.root.devices = [ "partition.btrfs1" "partition.btrfs2" ];
+      };
+
+      fileSystems."/" = {
+        label = "root";
+        storage = "btrfs.root";
+      };
+
+      swapDevices = [
+        { label = "swap1"; storage = "partition.swap1"; }
+        { label = "swap2"; storage = "partition.swap2"; }
+      ];
+    }
+  '';
 
-    part btrfs.1 --grow --ondisk=vdb
-    part btrfs.2 --grow --ondisk=vdc
+  f2fs = pkgs.writeText "f2fs.nix" ''
+    {
+      storage = {
+        disk.vdb.clear = true;
+        disk.vdb.initlabel = true;
+
+        partition.swap.size = "500M";
+        partition.swap.targetDevice = "disk.vdb";
+        partition.boot.size = "100M";
+        partition.boot.targetDevice = "disk.vdb";
+        partition.root.grow = true;
+        partition.root.targetDevice = "disk.vdb";
+      };
+
+      fileSystems."/boot" = {
+        label = "boot";
+        fsType = "f2fs";
+        storage = "partition.boot";
+      };
+
+      fileSystems."/" = {
+        label = "root";
+        fsType = "f2fs";
+        storage = "partition.root";
+      };
+
+      swapDevices = [
+        { label = "swap"; storage = "partition.swap"; }
+      ];
+    }
+  '';
 
-    btrfs / --data=0 --metadata=1 --label=root btrfs.1 btrfs.2
+  raid = pkgs.writeText "raid.nix" ''
+    {
+      storage = {
+        disk.vdb.clear = true;
+        disk.vdb.initlabel = true;
+
+        partition.raid01.size = "200M";
+        partition.raid01.targetDevice = "disk.vdb";
+        partition.swap1.size = "500M";
+        partition.swap1.targetDevice = "disk.vdb";
+        partition.raid11.grow = true;
+        partition.raid11.targetDevice = "disk.vdb";
+
+        disk.vdc.clear = true;
+        disk.vdc.initlabel = true;
+
+        partition.raid02.size = "200M";
+        partition.raid02.targetDevice = "disk.vdc";
+        partition.swap2.size = "500M";
+        partition.swap2.targetDevice = "disk.vdc";
+        partition.raid12.grow = true;
+        partition.raid12.targetDevice = "disk.vdc";
+
+        mdraid.boot.level = 1;
+        mdraid.boot.devices = [ "partition.raid01" "partition.raid02" ];
+
+        mdraid.root.level = 1;
+        mdraid.root.devices = [ "partition.raid11" "partition.raid12" ];
+      };
+
+      fileSystems."/boot" = {
+        label = "boot";
+        fsType = "ext3";
+        storage = "mdraid.boot";
+      };
+
+      fileSystems."/" = {
+        label = "root";
+        fsType = "xfs";
+        storage = "mdraid.root";
+      };
+
+      swapDevices = [
+        { label = "swap1"; storage = "partition.swap1"; }
+        { label = "swap2"; storage = "partition.swap2"; }
+      ];
+    }
   '';
 
-  ksF2fs = pkgs.writeText "ks-f2fs" ''
-    clearpart --all --initlabel --drives=vdb
+  raidLvmCrypt = pkgs.writeText "raid-lvm-crypt.nix" ''
+    {
+      storage = {
+        disk.vdb.clear = true;
+        disk.vdb.initlabel = true;
 
-    part swap  --recommended --label=swap --fstype=swap --ondisk=vdb
-    part /boot --recommended --label=boot --fstype=f2fs --ondisk=vdb
-    part /     --recommended --label=root --fstype=f2fs --ondisk=vdb
-  '';
+        partition.raid1.grow = true;
+        partition.raid1.targetDevice = "disk.vdb";
 
-  ksRaid = pkgs.writeText "ks-raid" ''
-    clearpart --all --initlabel --drives=vdb,vdc
+        disk.vdc.clear = true;
+        disk.vdc.initlabel = true;
 
-    part raid.01 --size=200 --ondisk=vdb
-    part raid.02 --size=200 --ondisk=vdc
+        partition.raid2.grow = true;
+        partition.raid2.targetDevice = "disk.vdc";
 
-    part swap1 --size=500 --label=swap1 --fstype=swap --ondisk=vdb
-    part swap2 --size=500 --label=swap2 --fstype=swap --ondisk=vdc
+        mdraid.raid.level = 1;
+        mdraid.raid.devices = [ "partition.raid1" "partition.raid2" ];
 
-    part raid.11 --grow --ondisk=vdb
-    part raid.12 --grow --ondisk=vdc
+        /* TODO!
+        luks.volroot.passphrase = "x";
+        luks.volroot.targetDevice = "mdraid.raid";
+        */
 
-    raid /boot --level=1 --fstype=ext3 --device=md0 raid.01 raid.02
-    raid / --level=1 --fstype=xfs --device=md1 raid.11 raid.12
-  '';
+        volgroup.nixos.devices = [ "luks.volroot" ];
 
-  ksRaidLvmCrypt = pkgs.writeText "ks-lvm-crypt" ''
-    clearpart --all --initlabel --drives=vdb,vdc
+        logvol.boot.size = "200M";
+        logvol.boot.group = "volgroup.nixos";
 
-    part raid.1 --grow --ondisk=vdb
-    part raid.2 --grow --ondisk=vdc
+        logvol.swap.size = "500M";
+        logvol.swap.group = "volgroup.nixos";
 
-    raid pv.0 --level=1 --encrypted --passphrase=x --device=md0 raid.1 raid.2
+        logvol.root.grow = true;
+        logvol.root.group = "volgroup.nixos";
+      };
 
-    volgroup nixos pv.0
+      fileSystems."/boot" = {
+        label = "boot";
+        fsType = "ext3";
+        storage = "logvol.boot";
+      };
 
-    logvol /boot --size=200 --fstype=ext3 --name=boot --vgname=nixos
-    logvol swap --size=500 --fstype=swap --name=swap --vgname=nixos
-    logvol / --size=1000 --grow --fstype=ext4 --name=root --vgname=nixos
+      fileSystems."/" = {
+        label = "root";
+        fsType = "ext4";
+        storage = "logvol.root";
+      };
+
+      swapDevices = [
+        { label = "swap"; storage = "logvol.swap"; }
+      ];
+    }
   '';
+
 in {
   name = "partitiion";
 
   machine = { config, pkgs, ... }: {
     environment.systemPackages = [
-      pkgs.pythonPackages.nixpart0
+      pkgs.pythonPackages.nixpart
       pkgs.file pkgs.btrfs-progs pkgs.xfsprogs pkgs.lvm2
     ];
     virtualisation.emptyDiskImages = [ 4096 4096 ];
@@ -122,8 +273,8 @@ in {
     }
 
     sub kickstart {
-      $machine->copyFileFromHost($_[0], "/kickstart");
-      $machine->succeed("nixpart -v /kickstart");
+      $machine->copyFileFromHost($_[0], "/storage.nix");
+      $machine->succeed("nixpart -v /storage.nix");
       ensureSanity;
     }
 
@@ -178,7 +329,7 @@ in {
     }
 
     parttest "ext2, ext3 and ext4 filesystems", sub {
-      kickstart("${ksExt}");
+      nixpart("${ext}");
       ensurePartition("boot", "ext2");
       ensurePartition("swap", "swap");
       ensurePartition("nix", "ext3");
@@ -193,7 +344,7 @@ in {
 
     parttest "btrfs filesystem", sub {
       $machine->succeed("modprobe btrfs");
-      kickstart("${ksBtrfs}");
+      nixpart("${btrfs}");
       ensurePartition("swap1", "swap");
       ensurePartition("swap2", "swap");
       ensurePartition("/dev/vdb2", "btrfs");
@@ -205,7 +356,7 @@ in {
 
     parttest "f2fs filesystem", sub {
       $machine->succeed("modprobe f2fs");
-      kickstart("${ksF2fs}");
+      nixpart("${f2fs}");
       ensurePartition("swap", "swap");
       ensurePartition("boot", "f2fs");
       ensurePartition("root", "f2fs");
@@ -214,7 +365,7 @@ in {
     };
 
     parttest "RAID1 with XFS", sub {
-      kickstart("${ksRaid}");
+      nixpart("${raid}");
       ensurePartition("swap1", "swap");
       ensurePartition("swap2", "swap");
       ensurePartition("/dev/md0", "ext3");
@@ -227,7 +378,7 @@ in {
     };
 
     parttest "RAID1 with LUKS and LVM", sub {
-      kickstart("${ksRaidLvmCrypt}");
+      nixpart("${raidLvmCrypt}");
       ensurePartition("/dev/vdb1", "data");
       ensureNoPartition("vdb2");
       ensurePartition("/dev/vdc1", "data");
