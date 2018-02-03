From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Renamed enableLegacyCryptoVersion to enableLegacyCrypto
Date: Sat, 03 Feb 2018 16:50:52 +0000
Message-ID: <34559.patch.e626d7f37c89@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/e626d7f37c89869805a3f5058625cb9bfa089b5c
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 10 +++++-----
 pkgs/os-specific/linux/spl/default.nix  |  2 +-
 pkgs/os-specific/linux/zfs/default.nix  | 12 ++++++------
 pkgs/top-level/all-packages.nix         |  6 +++---
 4 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 5da4ae9fc562..50f90d40d960 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -28,10 +28,10 @@ let
     spl = kernel.splUnstable;
     zfs = kernel.zfsUnstable;
     zfsUser = pkgs.zfsUnstable;
-  } else if config.boot.zfs.enableLegacyCryptoVersion then {
-    spl = kernel.splLegacyCryptoVersion;
-    zfs = kernel.zfsLegacyCryptoVersion;
-    zfsUser = pkgs.zfsLegacyCryptoVersion;
+  } else if config.boot.zfs.enableLegacyCrypto then {
+    spl = kernel.splLegacyCrypto;
+    zfs = kernel.zfsLegacyCrypto;
+    zfsUser = pkgs.zfsLegacyCrypto;
   } else {
     spl = kernel.spl;
     zfs = kernel.zfs;
@@ -79,7 +79,7 @@ in
           '';
       };
 
-      enableLegacyCryptoVersion = mkOption {
+      enableLegacyCrypto = mkOption {
         type = types.bool;
         default = false;
         description = ''
diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index c4bc3563e9f9..ad4cd9f96854 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -71,7 +71,7 @@ in
       sha256 = "09py2dwj77f6s2qcnkwdslg5nxb3hq2bq39zpxpm6msqyifhl69h";
     };
 
-    splLegacyCryptoVersion = common {
+    splLegacyCrypto = common {
       version = "2017-12-21";
       rev = "c9821f1ccc647dfbd506f381b736c664d862d126";
       sha256 = "08r6sa36jaj6n54ap18npm6w85v5yn3x8ljg792h37f49b8kir6c";
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index daa5fe9ab0e4..a194de86b063 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -5,7 +5,7 @@
 , zlib, libuuid, python, attr, openssl
 
 # Kernel dependencies
-, kernel ? null, spl ? null, splUnstable ? null, splLegacyCryptoVersion ? null
+, kernel ? null, spl ? null, splUnstable ? null, splLegacyCrypto ? null
 }:
 
 with stdenv.lib;
@@ -19,7 +19,7 @@ let
     , spl
     , rev ? "zfs-${version}"
     , isUnstable ? false
-    , isLegacyCryptoVersion ? false
+    , isLegacyCrypto ? false
     , incompatibleKernelVersion ? null } @ args:
     if buildKernel &&
       (incompatibleKernelVersion != null) &&
@@ -45,7 +45,7 @@ let
            optionals buildKernel [ spl ]
         ++ optionals buildUser [ zlib libuuid python attr ]
         ++ optionals (buildUser && isUnstable) [ openssl ]
-        ++ optionals (buildUser && isLegacyCryptoVersion) [ openssl ];
+        ++ optionals (buildUser && isLegacyCrypto) [ openssl ];
 
       # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
       NIX_CFLAGS_LINK = "-lgcc_s";
@@ -179,7 +179,7 @@ in {
     spl = splUnstable;
   };
 
-  zfsLegacyCryptoVersion = common {
+  zfsLegacyCrypto = common {
     # comment/uncomment if breaking kernel versions are known
     incompatibleKernelVersion = null;
 
@@ -188,7 +188,7 @@ in {
 
     rev = "1d53657bf561564162e2ad6449f80fa0140f1dd6";
     sha256 = "0ibkhfz06cypgl2c869dzdbdx2i3m8ywwdmnzscv0cin5gm31vhx";
-    isLegacyCryptoVersion = true;
+    isLegacyCrypto = true;
 
     extraPatches = [
       (fetchpatch {
@@ -197,7 +197,7 @@ in {
       })
     ];
 
-    spl = splLegacyCryptoVersion;
+    spl = splLegacyCrypto;
   };
   
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41f1e817175f..d3cace2a6bf3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13100,7 +13100,7 @@ with pkgs;
     sch_cake = callPackage ../os-specific/linux/sch_cake { };
 
     inherit (callPackage ../os-specific/linux/spl {})
-      splStable splUnstable splLegacyCryptoVersion;
+      splStable splUnstable splLegacyCrypto;
 
     spl = splStable;
 
@@ -13131,7 +13131,7 @@ with pkgs;
     inherit (callPackage ../os-specific/linux/zfs {
       configFile = "kernel";
       inherit kernel spl;
-     }) zfsStable zfsUnstable zfsLegacyCryptoVersion;
+     }) zfsStable zfsUnstable zfsLegacyCrypto;
 
      zfs = zfsStable;
   });
@@ -13637,7 +13637,7 @@ with pkgs;
 
   inherit (callPackage ../os-specific/linux/zfs {
     configFile = "user";
-  }) zfsStable zfsUnstable zfsLegacyCryptoVersion;
+  }) zfsStable zfsUnstable zfsLegacyCrypto;
 
   zfs = zfsStable;
 
