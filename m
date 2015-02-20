From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change kernel config: improve squashfs support of kernel
Date: Fri, 20 Feb 2015 16:37:01 +0000
Message-ID: <6476.patch.0d1c39443b61@nixpkgs.nixlore.dev>
In-Reply-To: <6476@nixpkgs.nixlore.dev>
References: <6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6476/commits/0d1c39443b616408886cd8e9597d498c35d17e66
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3e92e9c3fa6a..7889e9c3cabe 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -189,6 +189,12 @@ with stdenv.lib;
   ${optionalString (versionAtLeast version "3.14") ''
     CEPH_FS_POSIX_ACL y
   ''}
+  SQUASHFS_FILE_DIRECT y
+  SQUASHFS_DECOMP_MULTI_PERCPU y
+  SQUASHFS_XATTR y
+  SQUASHFS_ZLIB y
+  SQUASHFS_LZO y
+  SQUASHFS_XZ y
 
   # Security related features.
   STRICT_DEVMEM y # Filter access to /dev/mem
