From: "Charles Strahan" <charles@cstrahan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: enable OverlayFS
Date: Wed, 01 Jun 2016 05:21:25 +0000
Message-ID: <15886.patch.566d1b5fe5ad@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886/commits/566d1b5fe5adbd4deb4149ef960c8110d2fc7b27
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://www.kernel.org/doc/Documentation/filesystems/overlayfs.txt

Partial fix for #15879
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 485cdd76f6ac..0b75869244d9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -254,6 +254,9 @@ with stdenv.lib;
   ${optionalString (versionAtLeast version "3.19") ''
     SQUASHFS_LZ4 y
   ''}
+  ${optionalString (versionAtLeast version "3.18") ''
+    OVERLAY_FS y
+  ''}
 
   # Security related features.
   STRICT_DEVMEM y # Filter access to /dev/mem
