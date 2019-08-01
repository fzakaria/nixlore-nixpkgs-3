From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nilfs2: init module
Date: Thu, 01 Aug 2019 20:17:21 +0000
Message-ID: <65748.patch.7a1a159c8c32@nixpkgs.nixlore.dev>
In-Reply-To: <65748@nixpkgs.nixlore.dev>
References: <65748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65748/commits/7a1a159c8c326354151950e62ea1f755c53990f7
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/tasks/filesystems/nilfs2.nix | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 nixos/modules/tasks/filesystems/nilfs2.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 15990177d741..026dab29eeac 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -901,6 +901,7 @@
   ./tasks/filesystems/f2fs.nix
   ./tasks/filesystems/jfs.nix
   ./tasks/filesystems/nfs.nix
+  ./tasks/filesystems/nilfs2.nix
   ./tasks/filesystems/ntfs.nix
   ./tasks/filesystems/reiserfs.nix
   ./tasks/filesystems/unionfs-fuse.nix
diff --git a/nixos/modules/tasks/filesystems/nilfs2.nix b/nixos/modules/tasks/filesystems/nilfs2.nix
new file mode 100644
index 000000000000..df4ef17a8f1f
--- /dev/null
+++ b/nixos/modules/tasks/filesystems/nilfs2.nix
@@ -0,0 +1,17 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  inInitrd = any (fs: fs == "nilfs2") config.boot.initrd.supportedFilesystems;
+  inSystem = any (fs: fs == "nilfs2") config.boot.supportedFilesystems;
+  enableNilfs2 = inInitrd || inSystem;
+
+in
+{
+  config = mkIf enableNilfs2 {
+    system.fsPackages = [ pkgs.nilfs-utils ];
+    boot.initrd.kernelModules = mkIf inInitrd [ "nilfs2" ];
+  };
+}
