From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/top-level: rename system.build.fileSystems to system.fileSystems
Date: Sat, 15 Feb 2020 03:59:11 +0000
Message-ID: <80162.patch.3b8287009886@nixpkgs.nixlore.dev>
In-Reply-To: <80162@nixpkgs.nixlore.dev>
References: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162/commits/3b8287009886b0aafaab496c2b35bf337ecca959
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system.build must be list of derivations, but now it also contains some
strings and complex fileSystems object. Here I extract this complex
object into a separate option.

This is internal option, hence no `mkRenamedOptionModule`. But even if
I wanted, this module would result into infinite recursion.
---
 nixos/modules/security/lock-kernel-modules.nix |  2 +-
 nixos/modules/system/boot/stage-1.nix          |  2 +-
 nixos/modules/tasks/encrypted-devices.nix      |  2 +-
 nixos/modules/tasks/filesystems.nix            | 11 ++++++++++-
 nixos/modules/tasks/filesystems/f2fs.nix       |  2 +-
 nixos/modules/tasks/filesystems/zfs.nix        |  4 ++--
 6 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index fc9e7939d814..65905251c2df 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -27,7 +27,7 @@ with lib;
           if x.fsType == "vfat"
             then [ "vfat" "nls-cp437" "nls-iso8859-1" ]
             else [ x.fsType ]
-        else []) config.system.build.fileSystems;
+        else []) config.system.fileSystems;
 
     systemd.services.disable-kernel-module-loading = rec {
       description = "Disable kernel module loading";
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 4c2d130d5a5d..1544d1b72607 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -29,7 +29,7 @@ let
   # The initrd only has to mount `/` or any FS marked as necessary for
   # booting (such as the FS containing `/nix/store`, or an FS needed for
   # mounting `/`, like `/` on a loopback).
-  fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
+  fileSystems = filter utils.fsNeededForBoot config.system.fileSystems;
 
   # A utility for enumerating the shared-library dependencies of a program
   findLibs = pkgs.buildPackages.writeShellScriptBin "find-libs" ''
diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index 2c9231f55236..061091221caa 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  fileSystems = config.system.build.fileSystems ++ config.swapDevices;
+  fileSystems = config.system.fileSystems ++ config.swapDevices;
   encDevs = filter (dev: dev.encrypted.enable) fileSystems;
   keyedEncDevs = filter (dev: dev.encrypted.keyFile != null) encDevs;
   keylessEncDevs = filter (dev: dev.encrypted.keyFile == null) encDevs;
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 0ade74b957a0..a8e87f623d72 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -178,6 +178,15 @@ in
       '';
     };
 
+    system.fileSystems = mkOption {
+      internal = true;
+      default = [];
+      type = with types; listOf unspecified;
+      description = ''
+        Topologically ordered list of config.fileSystems
+      '';
+    };
+
     system.fsPackages = mkOption {
       internal = true;
       default = [ ];
@@ -223,7 +232,7 @@ in
     ];
 
     # Export for use in other modules
-    system.build.fileSystems = fileSystems;
+    system.fileSystems = fileSystems;
     system.build.earlyMountScript = makeSpecialMounts (toposort fsBefore (attrValues config.boot.specialFileSystems)).result;
 
     boot.supportedFilesystems = map (fs: fs.fsType) fileSystems;
diff --git a/nixos/modules/tasks/filesystems/f2fs.nix b/nixos/modules/tasks/filesystems/f2fs.nix
index a305235979a2..a24b79470343 100644
--- a/nixos/modules/tasks/filesystems/f2fs.nix
+++ b/nixos/modules/tasks/filesystems/f2fs.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   inInitrd = any (fs: fs == "f2fs") config.boot.initrd.supportedFilesystems;
-  fileSystems = filter (x: x.fsType == "f2fs") config.system.build.fileSystems;
+  fileSystems = filter (x: x.fsType == "f2fs") config.build.fileSystems;
 in
 {
   config = mkIf (any (fs: fs == "f2fs") config.boot.supportedFilesystems) {
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index d14ba98ec48b..f88e3dc22507 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -39,7 +39,7 @@ let
 
   fsToPool = fs: datasetToPool fs.device;
 
-  zfsFilesystems = filter (x: x.fsType == "zfs") config.system.build.fileSystems;
+  zfsFilesystems = filter (x: x.fsType == "zfs") config.system.fileSystems;
 
   allPools = unique ((map fsToPool zfsFilesystems) ++ cfgZfs.extraPools);
 
@@ -467,7 +467,7 @@ in
 
       systemd.services = let
         getPoolFilesystems = pool:
-          filter (x: x.fsType == "zfs" && (fsToPool x) == pool) config.system.build.fileSystems;
+          filter (x: x.fsType == "zfs" && (fsToPool x) == pool) config.system.fileSystems;
 
         getPoolMounts = pool:
           let
