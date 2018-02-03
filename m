From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] zfs: adding new option for new encrypted dataset format
Date: Sat, 03 Feb 2018 16:50:47 +0000
Message-ID: <34559.patch.f1540fb34da0@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/f1540fb34da0c4dbc3aece3c888b6a1fba249bce
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 43 +++++++++++++++++++++++++
 pkgs/os-specific/linux/spl/default.nix  |  6 ++++
 pkgs/os-specific/linux/zfs/default.nix  | 29 ++++++++++++++++-
 pkgs/top-level/all-packages.nix         |  4 +--
 4 files changed, 79 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 2c0a165887bd..938c7b8b2ca3 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -28,6 +28,10 @@ let
     spl = kernel.splUnstable;
     zfs = kernel.zfsUnstable;
     zfsUser = pkgs.zfsUnstable;
+  } else if config.boot.zfs.enableCryptoStability then {
+    spl = kernel.splCryptoStability;
+    zfs = kernel.zfsCryptoStability;
+    zfsUser = pkgs.zfsUnstable;
   } else {
     spl = kernel.spl;
     zfs = kernel.zfs;
@@ -75,6 +79,45 @@ in
           '';
       };
 
+      enableCryptoStability = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Use ZFS with latest crypto stability patches. This was merged into
+          zfs master on feb 2, 2018. Those stability patches features a format
+          change for encrypted datasets. Old native encrypted datasets can still
+          be accessed but as read-only.
+          See https://github.com/zfsonlinux/zfs/pull/6864 for more details.
+          
+          If you have not created the root dataset as encrypted dataset but
+          used a childset as encryption root like the Nixos Wiki suggested ->
+          zroot/root/nixos (where 'zroot' is not encrypted but 'root' is encryp-
+          ted and nixos is encrypted as well due to inheritance), then updating
+          to the new format is a simlpe matter - you just need to have the free
+          space to do so:
+          0. Create a snapshot:
+                zfs snapshot zpool/root/nixos@now
+          1. Create a custom Nixos iso with crypto stability patch enabled
+          2. Boot into that live environment
+          3. Import the pool and load the key
+          4. Create a new encrypted dataset, e.g.
+                zfs create -o encryption=aes-256-gcm -o keyformat=passphrase
+                -o mountpoint=none zroot/rootNEW
+          5. Use zfs send and receive to copy the data to new format:
+                zfs send zpool/root/nixos@now | zfs receive zpool/rootNew/nixos
+          6. Set correct mountpoint for the newly created dataset:
+                zfs set moutpoint=legacy zpool/root/New/nixos
+          7. Rename the old dataset and the new one:
+                zfs rename zpool/root zpool/rootOLD
+                zfs rename zpool/rootNEW zpool/root
+          8. That should allow to boot Nixos already with new format. If you
+          other encrypted mounts, you will probably need to convert them to new
+          format as well first.
+          If you have encrypted your root dataset you will need to nuke it
+          and re-create completely anew.
+          '';
+      };
+
       extraPools = mkOption {
         type = types.listOf types.str;
         default = [];
diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index e0d1754dd749..69e3c76e70d4 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -70,4 +70,10 @@ in
       rev = "c9821f1ccc647dfbd506f381b736c664d862d126";
       sha256 = "08r6sa36jaj6n54ap18npm6w85v5yn3x8ljg792h37f49b8kir6c";
     };
+
+    splCryptoStability = common {
+      version = "2018-01-24";
+      rev = "23602fdb39e1254c669707ec9d2d0e6bcdbf1771";
+      sha256 = "09py2dwj77f6s2qcnkwdslg5nxb3hq2bq39zpxpm6msqyifhl69h";
+    };
 }
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 5489bc5abbec..a4d4b25d2feb 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -5,7 +5,7 @@
 , zlib, libuuid, python, attr, openssl
 
 # Kernel dependencies
-, kernel ? null, spl ? null, splUnstable ? null
+, kernel ? null, spl ? null, splUnstable ? null, splCryptoStability ? null
 }:
 
 with stdenv.lib;
@@ -19,6 +19,7 @@ let
     , spl
     , rev ? "zfs-${version}"
     , isUnstable ? false
+    , isCryptoStability ? false
     , incompatibleKernelVersion ? null } @ args:
     if buildKernel &&
       (incompatibleKernelVersion != null) &&
@@ -171,8 +172,34 @@ in {
         url = "https://github.com/Mic92/zfs/compare/ded8f06a3cfee...nixos-zfs-2017-09-12.patch";
         sha256 = "033wf4jn0h0kp0h47ai98rywnkv5jwvf3xwym30phnaf8xxdx8aj";
       })
+
     ];
 
     spl = splUnstable;
   };
+
+  zfsCryptoStability = common {
+    # comment/uncomment if breaking kernel versions are known
+    incompatibleKernelVersion = null;
+
+    # this package should point to a version / git revision compatible with the latest kernel release
+    version = "2018-02-02";
+
+    rev = "fbd42542686af053f0d162ec4630ffd4fff1cc30";
+    sha256 = "0qzkwnnk7kz1hwvcaqlpzi5yspfhhmd2alklc07k056ddzbx52qb";
+    isUnstable = true;
+    isCryptoStability = true;
+
+    extraPatches = [
+      # Mic92's patch updated for current zfs master
+      (fetchpatch {
+        url = "https://github.com/sjau/zfs/commit/72591199b36e4b4bddb6650717b5bb3121d508da.patch";
+        sha256 = "1vy0jv8q1zg778j6pf75acy89h2vlc4smy64incp6bdsykvy6xkb";
+      })
+
+    ];
+
+    spl = splCryptoStability;
+  };
+  
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b29b62913ac..4b1f408531b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13100,7 +13100,7 @@ with pkgs;
     sch_cake = callPackage ../os-specific/linux/sch_cake { };
 
     inherit (callPackage ../os-specific/linux/spl {})
-      splStable splUnstable;
+      splStable splUnstable splCryptoStability;
 
     spl = splStable;
 
@@ -13131,7 +13131,7 @@ with pkgs;
     inherit (callPackage ../os-specific/linux/zfs {
       configFile = "kernel";
       inherit kernel spl;
-     }) zfsStable zfsUnstable;
+     }) zfsStable zfsUnstable zfsCryptoStability;
 
      zfs = zfsStable;
   });
