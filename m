From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Inverting enableCryptoStability to enableLegacyCryptoVersion
Date: Sat, 03 Feb 2018 16:50:51 +0000
Message-ID: <34559.patch.a4af4232bb79@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/a4af4232bb790652a8d6b020a4f7aa60d2bf3fcc
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 22 ++++++++-------
 pkgs/os-specific/linux/spl/default.nix  | 12 ++++-----
 pkgs/os-specific/linux/zfs/default.nix  | 36 ++++++++++++-------------
 pkgs/top-level/all-packages.nix         |  6 ++---
 4 files changed, 40 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 71de150d6a83..5da4ae9fc562 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -28,10 +28,10 @@ let
     spl = kernel.splUnstable;
     zfs = kernel.zfsUnstable;
     zfsUser = pkgs.zfsUnstable;
-  } else if config.boot.zfs.enableCryptoStability then {
-    spl = kernel.splCryptoStability;
-    zfs = kernel.zfsCryptoStability;
-    zfsUser = pkgs.zfsCryptoStability;
+  } else if config.boot.zfs.enableLegacyCryptoVersion then {
+    spl = kernel.splLegacyCryptoVersion;
+    zfs = kernel.zfsLegacyCryptoVersion;
+    zfsUser = pkgs.zfsLegacyCryptoVersion;
   } else {
     spl = kernel.spl;
     zfs = kernel.zfs;
@@ -79,14 +79,18 @@ in
           '';
       };
 
-      enableCryptoStability = mkOption {
+      enableLegacyCryptoVersion = mkOption {
         type = types.bool;
         default = false;
         description = ''
-          Enabling this option will install a development version of ZFS on Linux
-          that contains a format change for encrypted dataset. Once installed and
-          booted, you can still access encrypted datasets that were created prior
-          to this version but they can only be mounted as read-only.
+          Enabling this option will allow you to continue to use the old format for
+          encrypted datasets. With the inclusion of stabiity patches the format of
+          encrypted datasets has changed. They can still be access and mounted but
+          in read-only mode mounted. It is highly recommended to convert them to
+          the new format.
+
+          This option is only for convenience to people that cannot convert their
+          datasets to the new format yet and it will be removed in due time.
 
           For migration strategies from old format to this new one, check the Wiki:
           https://nixos.wiki/wiki/NixOS_on_ZFS#Encrypted_Dataset_Format_Change
diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index 69e3c76e70d4..c4bc3563e9f9 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -66,14 +66,14 @@ in
     };
 
     splUnstable = common {
-      version = "2017-12-21";
-      rev = "c9821f1ccc647dfbd506f381b736c664d862d126";
-      sha256 = "08r6sa36jaj6n54ap18npm6w85v5yn3x8ljg792h37f49b8kir6c";
-    };
-
-    splCryptoStability = common {
       version = "2018-01-24";
       rev = "23602fdb39e1254c669707ec9d2d0e6bcdbf1771";
       sha256 = "09py2dwj77f6s2qcnkwdslg5nxb3hq2bq39zpxpm6msqyifhl69h";
     };
+
+    splLegacyCryptoVersion = common {
+      version = "2017-12-21";
+      rev = "c9821f1ccc647dfbd506f381b736c664d862d126";
+      sha256 = "08r6sa36jaj6n54ap18npm6w85v5yn3x8ljg792h37f49b8kir6c";
+    };
 }
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 54725f9d66f6..daa5fe9ab0e4 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -5,7 +5,7 @@
 , zlib, libuuid, python, attr, openssl
 
 # Kernel dependencies
-, kernel ? null, spl ? null, splUnstable ? null, splCryptoStability ? null
+, kernel ? null, spl ? null, splUnstable ? null, splLegacyCryptoVersion ? null
 }:
 
 with stdenv.lib;
@@ -19,7 +19,7 @@ let
     , spl
     , rev ? "zfs-${version}"
     , isUnstable ? false
-    , isCryptoStability ? false
+    , isLegacyCryptoVersion ? false
     , incompatibleKernelVersion ? null } @ args:
     if buildKernel &&
       (incompatibleKernelVersion != null) &&
@@ -44,7 +44,8 @@ let
       buildInputs =
            optionals buildKernel [ spl ]
         ++ optionals buildUser [ zlib libuuid python attr ]
-        ++ optionals (buildUser && isUnstable) [ openssl ];
+        ++ optionals (buildUser && isUnstable) [ openssl ]
+        ++ optionals (buildUser && isLegacyCryptoVersion) [ openssl ];
 
       # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
       NIX_CFLAGS_LINK = "-lgcc_s";
@@ -161,43 +162,42 @@ in {
     incompatibleKernelVersion = null;
 
     # this package should point to a version / git revision compatible with the latest kernel release
-    version = "2018-01-10";
+    version = "2018-02-02";
 
-    rev = "1d53657bf561564162e2ad6449f80fa0140f1dd6";
-    sha256 = "0ibkhfz06cypgl2c869dzdbdx2i3m8ywwdmnzscv0cin5gm31vhx";
+    rev = "fbd42542686af053f0d162ec4630ffd4fff1cc30";
+    sha256 = "0qzkwnnk7kz1hwvcaqlpzi5yspfhhmd2alklc07k056ddzbx52qb";
     isUnstable = true;
 
     extraPatches = [
+      # Mic92's patch updated for current zfs master
       (fetchpatch {
-        url = "https://github.com/Mic92/zfs/compare/ded8f06a3cfee...nixos-zfs-2017-09-12.patch";
-        sha256 = "033wf4jn0h0kp0h47ai98rywnkv5jwvf3xwym30phnaf8xxdx8aj";
+        url = "https://raw.githubusercontent.com/sjau/nix-expressions/master/customPatches/nixos-zfs-2018-02-02.patch";
+        sha256 = "1vy0jv8q1zg778j6pf75acy89h2vlc4smy64incp6bdsykvy6xkb";
       })
     ];
 
     spl = splUnstable;
   };
 
-  zfsCryptoStability = common {
+  zfsLegacyCryptoVersion = common {
     # comment/uncomment if breaking kernel versions are known
     incompatibleKernelVersion = null;
 
     # this package should point to a version / git revision compatible with the latest kernel release
-    version = "2018-02-02";
+    version = "2018-01-10";
 
-    rev = "fbd42542686af053f0d162ec4630ffd4fff1cc30";
-    sha256 = "0qzkwnnk7kz1hwvcaqlpzi5yspfhhmd2alklc07k056ddzbx52qb";
-    isUnstable = true;
-    isCryptoStability = true;
+    rev = "1d53657bf561564162e2ad6449f80fa0140f1dd6";
+    sha256 = "0ibkhfz06cypgl2c869dzdbdx2i3m8ywwdmnzscv0cin5gm31vhx";
+    isLegacyCryptoVersion = true;
 
     extraPatches = [
-      # Mic92's patch updated for current zfs master
       (fetchpatch {
-        url = "https://raw.githubusercontent.com/sjau/nix-expressions/master/customPatches/nixos-zfs-2018-02-02.patch";
-        sha256 = "1vy0jv8q1zg778j6pf75acy89h2vlc4smy64incp6bdsykvy6xkb";
+        url = "https://github.com/Mic92/zfs/compare/ded8f06a3cfee...nixos-zfs-2017-09-12.patch";
+        sha256 = "033wf4jn0h0kp0h47ai98rywnkv5jwvf3xwym30phnaf8xxdx8aj";
       })
     ];
 
-    spl = splCryptoStability;
+    spl = splLegacyCryptoVersion;
   };
   
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 361bff971364..41f1e817175f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13100,7 +13100,7 @@ with pkgs;
     sch_cake = callPackage ../os-specific/linux/sch_cake { };
 
     inherit (callPackage ../os-specific/linux/spl {})
-      splStable splUnstable splCryptoStability;
+      splStable splUnstable splLegacyCryptoVersion;
 
     spl = splStable;
 
@@ -13131,7 +13131,7 @@ with pkgs;
     inherit (callPackage ../os-specific/linux/zfs {
       configFile = "kernel";
       inherit kernel spl;
-     }) zfsStable zfsUnstable zfsCryptoStability;
+     }) zfsStable zfsUnstable zfsLegacyCryptoVersion;
 
      zfs = zfsStable;
   });
@@ -13637,7 +13637,7 @@ with pkgs;
 
   inherit (callPackage ../os-specific/linux/zfs {
     configFile = "user";
-  }) zfsStable zfsUnstable zfsCryptoStability;
+  }) zfsStable zfsUnstable zfsLegacyCryptoVersion;
 
   zfs = zfsStable;
 
