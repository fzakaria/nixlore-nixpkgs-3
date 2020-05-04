From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/filesystems/zfs: use current kernel
Date: Mon, 04 May 2020 20:20:47 +0000
Message-ID: <86835.patch.a1eb19586363@nixpkgs.nixlore.dev>
In-Reply-To: <86835@nixpkgs.nixlore.dev>
References: <86835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86835/commits/a1eb19586363a789693e8429632b106f87d65802
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 43347161a84c..af4dfcbc649c 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -22,10 +22,10 @@ let
   kernel = config.boot.kernelPackages;
 
   packages = if config.boot.zfs.enableUnstable then {
-    zfs = kernel.zfsUnstable;
+    zfs = kernel.zfsUnstable.override { kernel = kernel.kernel; };
     zfsUser = pkgs.zfsUnstable;
   } else {
-    zfs = kernel.zfs;
+    zfs = kernel.zfs.override { kernel = kernel.kernel; };
     zfsUser = pkgs.zfs;
   };
 
