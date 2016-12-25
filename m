From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/88] nixos/tests/storage: Split into sub-derivations
Date: Sun, 25 Dec 2016 06:10:22 +0000
Message-ID: <21403.patch.85e72e3abd4c@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/85e72e3abd4cb48cb4d387d893918421666ad5ce
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a specific test case is a bit icky if you need to comment out
the parts you don't want to run or wait for tests to succeed that you're
not even interested in.

This splits the subtests into its own derivations that can be simply
referenced using -A of nix-build/nix-instantiate.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/release.nix       |   2 +-
 nixos/tests/storage.nix | 639 ++++++++++++++++++++--------------------
 2 files changed, 322 insertions(+), 319 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 83398b5b40bd..2736758aa768 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -295,7 +295,7 @@ in rec {
   tests.sddm = callTest tests/sddm.nix {};
   tests.simple = callTest tests/simple.nix {};
   tests.smokeping = callTest tests/smokeping.nix {};
-  tests.storage = callTest tests/storage.nix {};
+  tests.storage = callSubTests tests/storage.nix {};
   tests.taskserver = callTest tests/taskserver.nix {};
   tests.tomcat = callTest tests/tomcat.nix {};
   tests.udisks2 = callTest tests/udisks2.nix {};
diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 87d22e050ecd..296f7bd90513 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -1,332 +1,165 @@
-import ./make-test.nix ({ pkgs, ... }:
-
-with pkgs.lib;
+{ system ? builtins.currentSystem }:
 
 let
-  mkConf = cfg: let
-    config = (import ../lib/eval-config.nix {
-      modules = singleton cfg;
-    }).config;
-  in pkgs.writeText "storage.xml" (builtins.toXML {
-    inherit (config) storage fileSystems swapDevices;
-  });
-
-  ext = {
-    storage = {
-      disk.vdb.clear = true;
-      disk.vdb.initlabel = true;
-
-      partition.boot.size = "100M";
-      partition.boot.targetDevice = "disk.vdb";
-      partition.swap.size = "500M";
-      partition.swap.targetDevice = "disk.vdb";
-      partition.nix.size = "500M";
-      partition.nix.targetDevice = "disk.vdb";
-      partition.root.grow = true;
-      partition.root.targetDevice = "disk.vdb";
-    };
-
-    fileSystems."/boot" = {
-      label = "boot";
-      fsType = "ext2";
-      storage = "partition.boot";
-    };
-
-    fileSystems."/nix" = {
-      label = "nix";
-      fsType = "ext3";
-      storage = "partition.nix";
-    };
-
-    fileSystems."/" = {
-      label = "root";
-      fsType = "ext4";
-      storage = "partition.root";
-    };
-
-    swapDevices = [
-      { label = "swap"; storage = "partition.swap"; }
-    ];
-  };
-
-  btrfs = {
-    storage = {
-      disk.vdb.clear = true;
-      disk.vdb.initlabel = true;
-
-      partition.swap1.size = "500M";
-      partition.swap1.targetDevice = "disk.vdb";
-      partition.btrfs1.grow = true;
-      partition.btrfs1.targetDevice = "disk.vdb";
-
-      disk.vdc.clear = true;
-      disk.vdc.initlabel = true;
-
-      partition.swap2.size = "500M";
-      partition.swap2.targetDevice = "disk.vdc";
-      partition.btrfs2.grow = true;
-      partition.btrfs2.targetDevice = "disk.vdc";
-
-      btrfs.root.data = 0;
-      btrfs.root.metadata = 1;
-      btrfs.root.devices = [ "partition.btrfs1" "partition.btrfs2" ];
-    };
-
-    fileSystems."/" = {
-      label = "root";
-      storage = "btrfs.root";
-    };
-
-    swapDevices = [
-      { label = "swap1"; storage = "partition.swap1"; }
-      { label = "swap2"; storage = "partition.swap2"; }
-    ];
-  };
-
-  f2fs = {
-    storage = {
-      disk.vdb.clear = true;
-      disk.vdb.initlabel = true;
-
-      partition.swap.size = "500M";
-      partition.swap.targetDevice = "disk.vdb";
-      partition.boot.size = "100M";
-      partition.boot.targetDevice = "disk.vdb";
-      partition.root.grow = true;
-      partition.root.targetDevice = "disk.vdb";
-    };
-
-    fileSystems."/boot" = {
-      label = "boot";
-      fsType = "f2fs";
-      storage = "partition.boot";
-    };
-
-    fileSystems."/" = {
-      label = "root";
-      fsType = "f2fs";
-      storage = "partition.root";
-    };
-
-    swapDevices = [
-      { label = "swap"; storage = "partition.swap"; }
-    ];
-  };
+  inherit (import ../lib/testing.nix { inherit system; }) pkgs makeTest;
 
-  raid = {
-    storage = {
-      disk.vdb.clear = true;
-      disk.vdb.initlabel = true;
-
-      partition.raid01.size = "200M";
-      partition.raid01.targetDevice = "disk.vdb";
-      partition.swap1.size = "500M";
-      partition.swap1.targetDevice = "disk.vdb";
-      partition.raid11.grow = true;
-      partition.raid11.targetDevice = "disk.vdb";
-
-      disk.vdc.clear = true;
-      disk.vdc.initlabel = true;
-
-      partition.raid02.size = "200M";
-      partition.raid02.targetDevice = "disk.vdc";
-      partition.swap2.size = "500M";
-      partition.swap2.targetDevice = "disk.vdc";
-      partition.raid12.grow = true;
-      partition.raid12.targetDevice = "disk.vdc";
-
-      mdraid.boot.level = 1;
-      mdraid.boot.devices = [ "partition.raid01" "partition.raid02" ];
-
-      mdraid.root.level = 1;
-      mdraid.root.devices = [ "partition.raid11" "partition.raid12" ];
-    };
+  mkStorageTest = name: attrs: makeTest {
+    name = "storage-${name}";
 
-    fileSystems."/boot" = {
-      label = "boot";
-      fsType = "ext3";
-      storage = "mdraid.boot";
+    machine = { config, pkgs, ... }: {
+      environment.systemPackages = [
+        pkgs.nixpart pkgs.file pkgs.btrfs-progs pkgs.xfsprogs pkgs.lvm2
+      ];
+      virtualisation.emptyDiskImages = [ 4096 4096 ];
     };
 
-    fileSystems."/" = {
-      label = "root";
-      fsType = "xfs";
-      storage = "mdraid.root";
-    };
-
-    swapDevices = [
-      { label = "swap1"; storage = "partition.swap1"; }
-      { label = "swap2"; storage = "partition.swap2"; }
-    ];
-  };
-
-  raidLvmCrypt = {
-    storage = {
-      disk.vdb.clear = true;
-      disk.vdb.initlabel = true;
-
-      partition.raid1.grow = true;
-      partition.raid1.targetDevice = "disk.vdb";
-
-      disk.vdc.clear = true;
-      disk.vdc.initlabel = true;
-
-      partition.raid2.grow = true;
-      partition.raid2.targetDevice = "disk.vdc";
-
-      mdraid.raid.level = 1;
-      mdraid.raid.devices = [ "partition.raid1" "partition.raid2" ];
+    testScript = ''
+      my $diskStart;
+      my @mtab;
 
-      /* TODO!
-      luks.volroot.passphrase = "x";
-      luks.volroot.targetDevice = "mdraid.raid";
-      */
-
-      volgroup.nixos.devices = [ "luks.volroot" ];
-
-      logvol.boot.size = "200M";
-      logvol.boot.group = "volgroup.nixos";
-
-      logvol.swap.size = "500M";
-      logvol.swap.group = "volgroup.nixos";
-
-      logvol.root.grow = true;
-      logvol.root.group = "volgroup.nixos";
-    };
+      sub getMtab {
+        my $mounts = $machine->succeed("cat /proc/mounts");
+        chomp $mounts;
+        return map [split], split /\n/, $mounts;
+      }
 
-    fileSystems."/boot" = {
-      label = "boot";
-      fsType = "ext3";
-      storage = "logvol.boot";
-    };
+      sub ensureSanity {
+        # Check whether the filesystem in /dev/vda is still intact
+        my $newDiskStart = $machine->succeed("dd if=/dev/vda bs=512 count=1");
+        if ($diskStart ne $newDiskStart) {
+          $machine->log("Something went wrong, the partitioner wrote " .
+                        "something into the first 512 bytes of /dev/vda!");
+          die;
+        }
 
-    fileSystems."/" = {
-      label = "root";
-      fsType = "ext4";
-      storage = "logvol.root";
-    };
+        # Check whether nixpart has unmounted anything
+        my @currentMtab = getMtab;
+        for my $mount (@mtab) {
+          my $path = $mount->[1];
+          unless (grep { $_->[1] eq $path } @currentMtab) {
+            $machine->log("The partitioner seems to have unmounted $path.");
+            die;
+          }
+        }
+      }
 
-    swapDevices = [
-      { label = "swap"; storage = "logvol.swap"; }
-    ];
-  };
+      sub nixpart {
+        $machine->copyFileFromHost('${let
+          config = (import ../lib/eval-config.nix {
+            modules = pkgs.lib.singleton attrs.config;
+          }).config;
+        in pkgs.writeText "storage.xml" (builtins.toXML {
+          inherit (config) storage fileSystems swapDevices;
+        })}', "/storage.xml");
+        $machine->succeed("nixpart -v --from-xml /storage.xml");
+        ensureSanity;
+      }
 
-in {
-  name = "partitiion";
+      sub ensurePartition {
+        my ($name, $match) = @_;
+        my $path = $name =~ /^\// ? $name : "/dev/disk/by-label/$name";
+        my $out = $machine->succeed("file -Ls $path");
+        my @matches = grep(/^$path: .*$match/i, $out);
+        if (!@matches) {
+          $machine->log("Partition on $path was expected to have a " .
+                        "file system that matches $match, but instead " .
+                        "has: $out");
+          die;
+        }
+      }
 
-  machine = { config, pkgs, ... }: {
-    environment.systemPackages = [
-      pkgs.nixpart pkgs.file pkgs.btrfs-progs pkgs.xfsprogs pkgs.lvm2
-    ];
-    virtualisation.emptyDiskImages = [ 4096 4096 ];
-  };
+      sub ensureNoPartition {
+        $machine->succeed("test ! -e /dev/$_[0]");
+      }
 
-  testScript = ''
-    my $diskStart;
-    my @mtab;
+      sub ensureMountPoint {
+        $machine->succeed("mountpoint $_[0]");
+      }
 
-    sub getMtab {
-      my $mounts = $machine->succeed("cat /proc/mounts");
-      chomp $mounts;
-      return map [split], split /\n/, $mounts;
-    }
+      sub remountAndCheck {
+        $machine->nest("Remounting partitions:", sub {
+          # XXX: "findmnt -ARunl -oTARGET /mnt" seems to NOT print all mounts!
+          my $getmountsCmd = "cat /proc/mounts | cut -d' ' -f2 | grep '^/mnt'";
+          # Insert canaries first
+          my $canaries = $machine->succeed($getmountsCmd . " | while read p;" .
+                                           " do touch \"\$p/canary\";" .
+                                           " echo \"\$p/canary\"; done");
+          # Now unmount manually
+          $machine->succeed($getmountsCmd . " | tac | xargs -r umount");
+          # /mnt should be empty or non-existing
+          my $found = $machine->succeed("find /mnt -mindepth 1");
+          chomp $found;
+          if ($found) {
+            $machine->log("Cruft found in /mnt:\n$found");
+            die;
+          }
+          # Try to remount with nixpart
+          $machine->succeed("nixpart -vm --from-xml /storage.xml");
+          ensureMountPoint("/mnt");
+          # Check if our beloved canaries are dead
+          chomp $canaries;
+          $machine->nest("Checking canaries:", sub {
+            for my $canary (split /\n/, $canaries) {
+              $machine->succeed("test -e '$canary'");
+            }
+          });
+        });
+      }
 
-    sub parttest {
-      my ($desc, $code) = @_;
-      $machine->start;
-      $machine->waitForUnit("default.target");
+      $machine->waitForUnit("multi-user.target");
 
       # Gather mounts and superblock
       @mtab = getMtab;
       $diskStart = $machine->succeed("dd if=/dev/vda bs=512 count=1");
 
-      subtest($desc, $code);
-      $machine->shutdown;
-    }
-
-    sub ensureSanity {
-      # Check whether the filesystem in /dev/vda is still intact
-      my $newDiskStart = $machine->succeed("dd if=/dev/vda bs=512 count=1");
-      if ($diskStart ne $newDiskStart) {
-        $machine->log("Something went wrong, the partitioner wrote " .
-                      "something into the first 512 bytes of /dev/vda!");
-        die;
-      }
+      $machine->execute("mkdir /mnt");
 
-      # Check whether nixpart has unmounted anything
-      my @currentMtab = getMtab;
-      for my $mount (@mtab) {
-        my $path = $mount->[1];
-        unless (grep { $_->[1] eq $path } @currentMtab) {
-          $machine->log("The partitioner seems to have unmounted $path.");
-          die;
-        }
-      }
-    }
-
-    sub checkMount {
-      my $mounts = $machine->succeed("cat /proc/mounts");
-
-    }
-
-    sub nixpart {
-      $machine->copyFileFromHost($_[0], "/storage.xml");
-      $machine->succeed("nixpart -v --from-xml /storage.xml");
-      ensureSanity;
-    }
-
-    sub ensurePartition {
-      my ($name, $match) = @_;
-      my $path = $name =~ /^\// ? $name : "/dev/disk/by-label/$name";
-      my $out = $machine->succeed("file -Ls $path");
-      my @matches = grep(/^$path: .*$match/i, $out);
-      if (!@matches) {
-        $machine->log("Partition on $path was expected to have a " .
-                      "file system that matches $match, but instead has: $out");
-        die;
-      }
-    }
-
-    sub ensureNoPartition {
-      $machine->succeed("test ! -e /dev/$_[0]");
-    }
-
-    sub ensureMountPoint {
-      $machine->succeed("mountpoint $_[0]");
-    }
-
-    sub remountAndCheck {
-      $machine->nest("Remounting partitions:", sub {
-        # XXX: "findmnt -ARunl -oTARGET /mnt" seems to NOT print all mounts!
-        my $getmounts_cmd = "cat /proc/mounts | cut -d' ' -f2 | grep '^/mnt'";
-        # Insert canaries first
-        my $canaries = $machine->succeed($getmounts_cmd . " | while read p;" .
-                                         " do touch \"\$p/canary\";" .
-                                         " echo \"\$p/canary\"; done");
-        # Now unmount manually
-        $machine->succeed($getmounts_cmd . " | tac | xargs -r umount");
-        # /mnt should be empty or non-existing
-        my $found = $machine->succeed("find /mnt -mindepth 1");
-        chomp $found;
-        if ($found) {
-          $machine->log("Cruft found in /mnt:\n$found");
-          die;
-        }
-        # Try to remount with nixpart
-        $machine->succeed("nixpart -vm --from-xml /storage.xml");
-        ensureMountPoint("/mnt");
-        # Check if our beloved canaries are dead
-        chomp $canaries;
-        $machine->nest("Checking canaries:", sub {
-          for my $canary (split /\n/, $canaries) {
-            $machine->succeed("test -e '$canary'");
-          }
-        });
-      });
-    }
+      ${attrs.testScript}
+    '';
+  };
+
+in pkgs.lib.mapAttrs mkStorageTest {
+  ext = {
+    config = {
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
+    };
 
-    parttest "ext2, ext3 and ext4 filesystems", sub {
-      nixpart("${mkConf ext}");
+    testScript = ''
+      nixpart;
       ensurePartition("boot", "ext2");
       ensurePartition("swap", "swap");
       ensurePartition("nix", "ext3");
@@ -337,11 +170,47 @@ in {
       remountAndCheck;
       ensureMountPoint("/mnt/boot");
       ensureMountPoint("/mnt/nix");
+    '';
+  };
+
+  btrfs = {
+    config = {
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
     };
 
-    parttest "btrfs filesystem", sub {
+    testScript = ''
       $machine->succeed("modprobe btrfs");
-      nixpart("${mkConf btrfs}");
+      nixpart;
       ensurePartition("swap1", "swap");
       ensurePartition("swap2", "swap");
       ensurePartition("/dev/vdb2", "btrfs");
@@ -349,20 +218,101 @@ in {
       ensureNoPartition("vdb3");
       ensureNoPartition("vdc3");
       remountAndCheck;
+    '';
+  };
+
+  f2fs = {
+    config = {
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
     };
 
-    parttest "f2fs filesystem", sub {
+    testScript = ''
       $machine->succeed("modprobe f2fs");
-      nixpart("${mkConf f2fs}");
+      nixpart;
       ensurePartition("swap", "swap");
       ensurePartition("boot", "f2fs");
       ensurePartition("root", "f2fs");
       remountAndCheck;
       ensureMountPoint("/mnt/boot", "f2fs");
+    '';
+  };
+
+  mdraid = {
+    config = {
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
     };
 
-    parttest "RAID1 with XFS", sub {
-      nixpart("${mkConf raid}");
+    testScript = ''
+      nixpart;
       ensurePartition("swap1", "swap");
       ensurePartition("swap2", "swap");
       ensurePartition("/dev/md0", "ext3");
@@ -372,10 +322,63 @@ in {
       ensureNoPartition("md2");
       remountAndCheck;
       ensureMountPoint("/mnt/boot");
+    '';
+  };
+
+  raidLvmCrypt = {
+    config = {
+      storage = {
+        disk.vdb.clear = true;
+        disk.vdb.initlabel = true;
+
+        partition.raid1.grow = true;
+        partition.raid1.targetDevice = "disk.vdb";
+
+        disk.vdc.clear = true;
+        disk.vdc.initlabel = true;
+
+        partition.raid2.grow = true;
+        partition.raid2.targetDevice = "disk.vdc";
+
+        mdraid.raid.level = 1;
+        mdraid.raid.devices = [ "partition.raid1" "partition.raid2" ];
+
+        /* TODO!
+        luks.volroot.passphrase = "x";
+        luks.volroot.targetDevice = "mdraid.raid";
+        */
+
+        volgroup.nixos.devices = [ "luks.volroot" ];
+
+        logvol.boot.size = "200M";
+        logvol.boot.group = "volgroup.nixos";
+
+        logvol.swap.size = "500M";
+        logvol.swap.group = "volgroup.nixos";
+
+        logvol.root.grow = true;
+        logvol.root.group = "volgroup.nixos";
+      };
+
+      fileSystems."/boot" = {
+        label = "boot";
+        fsType = "ext3";
+        storage = "logvol.boot";
+      };
+
+      fileSystems."/" = {
+        label = "root";
+        fsType = "ext4";
+        storage = "logvol.root";
+      };
+
+      swapDevices = [
+        { label = "swap"; storage = "logvol.swap"; }
+      ];
     };
 
-    parttest "RAID1 with LUKS and LVM", sub {
-      nixpart("${mkConf raidLvmCrypt}");
+    testScript = ''
+      nixpart;
       ensurePartition("/dev/vdb1", "data");
       ensureNoPartition("vdb2");
       ensurePartition("/dev/vdc1", "data");
@@ -390,6 +393,6 @@ in {
 
       remountAndCheck;
       ensureMountPoint("/mnt/boot");
-    };
-  '';
-})
+    '';
+  };
+}
