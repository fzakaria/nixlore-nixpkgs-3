From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] nvidia-x11: add libelf to buildInputs
Date: Sun, 14 Jan 2018 00:00:44 +0000
Message-ID: <33844.patch.e07d6b944507@nixpkgs.nixlore.dev>
In-Reply-To: <33844@nixpkgs.nixlore.dev>
References: <33844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33844/commits/e07d6b9445077bdb4aa5e03c54e41f58b2951586
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Hrdinka <c.github@hrdinka.at>
(cherry picked from commit d1bfa7ee08075fd5630f7076d7db6b234f657df5)
---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 0d19079fe662..74936a02ce7d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -12,7 +12,7 @@
 }:
 
 { stdenv, callPackage, callPackage_i686, fetchurl, fetchpatch
-, kernel ? null, xorg, zlib, perl, nukeReferences
+, kernel ? null, libelf, xorg, zlib, perl, nukeReferences
 , # Whether to build the libraries only (i.e. not the kernel module or
   # nvidia-settings).  Used to support 32-bit binaries on 64-bit
   # Linux.
@@ -64,6 +64,8 @@ let
 
     nativeBuildInputs = [ perl nukeReferences ];
 
+    buildInputs = [ libelf ];
+
     disallowedReferences = optional (!libsOnly) [ kernel.dev ];
 
     passthru = {
