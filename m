From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] zfs: adding new option for new encrypted dataset format
Date: Sat, 03 Feb 2018 16:50:48 +0000
Message-ID: <34559.patch.73c1745290b6@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/73c1745290b6960496ad445ce5550bd642ea12ef
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 4 ++--
 pkgs/os-specific/linux/zfs/default.nix  | 2 --
 pkgs/top-level/all-packages.nix         | 2 +-
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 938c7b8b2ca3..c62d85ca6f44 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -31,7 +31,7 @@ let
   } else if config.boot.zfs.enableCryptoStability then {
     spl = kernel.splCryptoStability;
     zfs = kernel.zfsCryptoStability;
-    zfsUser = pkgs.zfsUnstable;
+    zfsUser = pkgs.zfsCryptoStability;
   } else {
     spl = kernel.spl;
     zfs = kernel.zfs;
@@ -88,7 +88,7 @@ in
           change for encrypted datasets. Old native encrypted datasets can still
           be accessed but as read-only.
           See https://github.com/zfsonlinux/zfs/pull/6864 for more details.
-          
+
           If you have not created the root dataset as encrypted dataset but
           used a childset as encryption root like the Nixos Wiki suggested ->
           zroot/root/nixos (where 'zroot' is not encrypted but 'root' is encryp-
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index a4d4b25d2feb..84601398c0c5 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -172,7 +172,6 @@ in {
         url = "https://github.com/Mic92/zfs/compare/ded8f06a3cfee...nixos-zfs-2017-09-12.patch";
         sha256 = "033wf4jn0h0kp0h47ai98rywnkv5jwvf3xwym30phnaf8xxdx8aj";
       })
-
     ];
 
     spl = splUnstable;
@@ -196,7 +195,6 @@ in {
         url = "https://github.com/sjau/zfs/commit/72591199b36e4b4bddb6650717b5bb3121d508da.patch";
         sha256 = "1vy0jv8q1zg778j6pf75acy89h2vlc4smy64incp6bdsykvy6xkb";
       })
-
     ];
 
     spl = splCryptoStability;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b1f408531b0..361bff971364 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13637,7 +13637,7 @@ with pkgs;
 
   inherit (callPackage ../os-specific/linux/zfs {
     configFile = "user";
-  }) zfsStable zfsUnstable;
+  }) zfsStable zfsUnstable zfsCryptoStability;
 
   zfs = zfsStable;
 
