From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update common-config.nix
Date: Sun, 28 Aug 2016 13:15:41 +0000
Message-ID: <18058.patch.d6f6d1a55c5c@nixpkgs.nixlore.dev>
In-Reply-To: <18058@nixpkgs.nixlore.dev>
References: <18058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18058/commits/d6f6d1a55c5c778512b73a98b3e0bbc3e8cd864d
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 603b1c318c83..dd79438bbff3 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -105,7 +105,7 @@ with stdenv.lib;
   WAN? y
 
   # Networking options.
-  NET? y
+  NET y
   IP_PNP? n
   ${optionalString (versionOlder version "3.13") ''
     IPV6_PRIVACY y
@@ -209,7 +209,7 @@ with stdenv.lib;
   # Filesystem options - in particular, enable extended attributes and
   # ACLs for all filesystems that support them.
   FANOTIFY? y
-  TMPFS? y
+  TMPFS y
   EXT2_FS_XATTR? y
   EXT2_FS_POSIX_ACL? y
   EXT2_FS_SECURITY y
