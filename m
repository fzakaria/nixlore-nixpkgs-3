From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] lean4: tweak cmakeFlags
Date: Thu, 12 Nov 2026 23:14:38 +0000
Message-ID: <587419.patch.89703a5f61d1@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/89703a5f61d1e913573477d4a101df039062a404
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231438.1iWnCfvrbbT-78egyHh1qXFDNGusDiH4GfauvFhF7rU@z>

- USE_GITHASH, INSTALL_CADICAL, INSTALL_LICENSE are not reaching the
inner CMake incantation they are meant to affect with the current
`cmakeFlags` attr. The top-level CMakeLists.txt does not forward "typed"
flags like `-DFOO:BOOL=FALSE` or `-DBAR:STRING=BAZ`:
https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/CMakeLists.txt#L22

- Pass --no-ansi to Lake during builds using it (i.e. stage1 and after)
for better log output with a "dumb" terminal.

- Manually specify `LEAN_PLATFORM_TARGET`, since gcc does not support
the `--print-target-triple` flag. maybe related:
https://github.com/NixOS/nixpkgs/issues/532353
---
 pkgs/by-name/le/lean4/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 1a60f72ff72c..a3fddc17849f 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -92,12 +92,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vNVZw2YsDkf0GcdFTNb/fXMQLQYvoc8P425LupPShpo=";
   };
 
+  # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
+  # the flags to each stage otherwise.
   cmakeFlags = [
-    (lib.cmakeBool "USE_GITHASH" false)
-    (lib.cmakeBool "INSTALL_LICENSE" false)
-    (lib.cmakeBool "INSTALL_CADICAL" false)
-    (lib.cmakeBool "USE_MIMALLOC" enableMimalloc)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MIMALLOC" finalAttrs.mimalloc-src.outPath)
+    "-DUSE_GITHASH=OFF"
+    "-DINSTALL_CADICAL=OFF"
+    "-DINSTALL_LICENSE=OFF"
+    "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
+    "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src.outPath}"
+
+    # Better log output with a "dumb" terminal
+    "-DLEAN_EXTRA_LAKE_OPTS=--no-ansi"
+
+    # Fix `System.Platform.target` not being set
+    "-DLEAN_PLATFORM_TARGET=${stdenv.hostPlatform.config}"
   ];
 
   postFixup = ''
