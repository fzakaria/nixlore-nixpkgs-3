From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: move XFS_FS to extra kernel config, add additional platform with user namespaces support
Date: Tue, 24 Sep 2013 08:39:29 +0000
Message-ID: <1006.patch.8672775a8d1d@nixpkgs.nixlore.dev>
In-Reply-To: <1006@nixpkgs.nixlore.dev>
References: <1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1006/commits/8672775a8d1d8495bb941e6ebebbfd953fd998af
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix |  3 ---
 pkgs/top-level/platforms.nix                    | 15 +++++++++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index d4f7c4e67187..633bacc67e26 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -148,9 +148,6 @@ with stdenv.lib;
   REISERFS_FS_SECURITY y
   JFS_POSIX_ACL y
   JFS_SECURITY y
-  XFS_QUOTA y
-  XFS_POSIX_ACL y
-  XFS_RT y # XFS Realtime subvolume support
   OCFS2_DEBUG_MASKLOG n
   BTRFS_FS_POSIX_ACL y
   UBIFS_FS_XATTR? y
diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
index d6408286581d..e221c957e049 100644
--- a/pkgs/top-level/platforms.nix
+++ b/pkgs/top-level/platforms.nix
@@ -10,12 +10,27 @@ rec {
     # Currently ignored - it should be set according to 'system' once it is
     # not ignored. This is for stdenv-updates.
     kernelArch = "i386";
+    kernelExtraConfig =
+      ''
+        # Move to common-config when XFS will support USER_NS
+        XFS_QUOTA y
+        XFS_POSIX_ACL y
+        XFS_RT y # XFS Realtime subvolume support
+      '';
   };
 
   pc_simplekernel = pc // {
     kernelAutoModules = false;
   };
 
+  pc_userns = pc // {
+    kernelExtraConfig =
+      ''
+        XFS_FS n
+        USER_NS y
+      '';
+  };
+
   sheevaplug = {
     name = "sheevaplug";
     kernelMajor = "2.6";
