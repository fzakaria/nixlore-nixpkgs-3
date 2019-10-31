From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/qemu-vm: Option to not share Nix store with host
Date: Thu, 31 Oct 2019 07:09:28 +0000
Message-ID: <72354.patch.f3df5ab198dd@nixpkgs.nixlore.dev>
In-Reply-To: <72354@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354/commits/f3df5ab198ddd6e2140f3cf466a45f9584df1d6c
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the store is not shared, the closure used in the VM it is packaged
up in a squashfs, just like the ISO installer does.
---
 nixos/modules/virtualisation/qemu-vm.nix | 59 ++++++++++++++++++++----
 1 file changed, 49 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 9154b0c00d73..eb6bfa1dee75 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1,9 +1,9 @@
 # This module creates a virtual machine from the NixOS configuration.
 # Building the `config.system.build.vm' attribute gives you a command
 # that starts a KVM/QEMU VM running the NixOS configuration defined in
-# `config'.  The Nix store is shared read-only with the host, which
-# makes (re)building VMs very efficient.  However, it also means you
-# can't reconfigure the guest inside the guest - you need to rebuild
+# `config'.  The Nix store is typically shared read-only with the host,
+# which makes (re)building VMs very efficient.  However, it also means
+# you can't reconfigure the guest inside the guest - you need to rebuild
 # the VM in the host.  On the other hand, the root filesystem is a
 # read/writable disk image persistent across VM reboots.
 
@@ -161,7 +161,9 @@ let
           -smp ${toString config.virtualisation.cores} \
           -device virtio-rng-pci \
           ${concatStringsSep " " config.virtualisation.qemu.networkingOptions} \
-          -virtfs local,path=/nix/store,security_model=none,mount_tag=store \
+          ${optionalString cfg.shareNixStore ''
+            -virtfs local,path=/nix/store,security_model=none,mount_tag=store \
+          ''} \
           -virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
           -virtfs local,path=''${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
           ${drivesCmdLine config.virtualisation.qemu.drives} \
@@ -348,16 +350,30 @@ in
           '';
       };
 
+    virtualisation.shareNixStore =
+      mkOption {
+        default = true;
+        type = types.bool;
+        description =
+          ''
+            Allow the guest to see the host's Nix store.  Recommended --
+            this makes building the VM much faster requires less disk
+            space.  Disable to give the guest a separate, fresh store
+            in a squashfs that contains only the closure of the guest's
+            dependencies.
+          '';
+      };
+
     virtualisation.pathsInNixDB =
       mkOption {
         default = [];
         description =
           ''
             The list of paths whose closure is registered in the Nix
-            database in the VM.  All other paths in the host Nix store
-            appear in the guest Nix store as well, but are considered
-            garbage (because they are not registered in the Nix
-            database in the guest).
+            database in the VM.  If virtualisation.shareNixStore is true,
+            all other paths in the host Nix store appear in the guest Nix
+            store as well, but are considered garbage (because they are
+            not registered in the Nix database in the guest).
           '';
       };
 
@@ -384,7 +400,7 @@ in
         description =
           ''
             If enabled, the Nix store in the VM is made writable by
-            layering an overlay filesystem on top of the host's Nix
+            layering an overlay filesystem on top of the read-only Nix
             store.
           '';
       };
@@ -598,12 +614,17 @@ in
 
     boot.initrd.availableKernelModules =
       optional cfg.writableStore "overlay"
+      ++ optional (!cfg.shareNixStore) "squashfs"
       ++ optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx";
 
     virtualisation.bootDevice = mkDefault (driveDeviceName 1);
 
     virtualisation.pathsInNixDB = [ config.system.build.toplevel ];
 
+    system.build.squashfsStore = pkgs.callPackage ../../lib/make-squashfs.nix {
+      storeContents = cfg.pathsInNixDB;
+    };
+
     # FIXME: Consolidate this one day.
     virtualisation.qemu.options = mkMerge [
       (mkIf (pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) [
@@ -646,6 +667,18 @@ in
           deviceExtraOpts.bootindex = "1";
         }
       ])
+      (mkIf (!cfg.shareNixStore) [
+        {
+          name = "nixstore";
+          file = "${config.system.build.squashfsStore}";
+          driveExtraOpts = {
+            format = "raw";
+            read-only = "on";
+            werror = "report";
+          };
+          deviceExtraOpts.bootindex = "1";
+        }
+      ])
       (imap0 (idx: _: {
         file = "$(pwd)/empty${toString idx}.qcow2";
         driveExtraOpts.werror = "report";
@@ -661,10 +694,16 @@ in
     fileSystems = mkVMOverride (
       { "/".device = cfg.bootDevice;
         ${if cfg.writableStore then "/nix/.ro-store" else "/nix/store"} =
-          { device = "store";
+          if cfg.shareNixStore then {
+            device = "store";
             fsType = "9p";
             options = [ "trans=virtio" "version=9p2000.L" "cache=loose" ];
             neededForBoot = true;
+          } else {
+            device = lookupDriveDeviceName "nixstore" cfg.qemu.drives;
+            fsType = "squashfs";
+            options = [ "ro" ];
+            neededForBoot = true;
           };
         "/tmp" = mkIf config.boot.tmpOnTmpfs
           { device = "tmpfs";
