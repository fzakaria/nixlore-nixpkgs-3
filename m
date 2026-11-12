From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] lean4: 4.35.0 -> 4.36.0
Date: Thu, 12 Nov 2026 23:14:45 +0000
Message-ID: <587419.patch.b27b94a968b6@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/b27b94a968b6ef335a827b7e11aeafd2f5ce3d1c
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231445.eWArahpfnTq7aoYJ8dLIDmxqEfZHqU3uKx_Y_GCnY5g@z>

libcadical.a is now statically linked into libleanshared.so. Upstream
builds libcadical.a with -fvisibility=hidden to avoid re-exporting its
symbols.

We can achieve the same result with suitable linker flags.

For this release, it seems that we are forced to build up to stage2 to
get around an issue with the checked-in stage0 (it does not include this
revert: https://github.com/leanprover/lean4/pull/15655).

Also, make the cadical' buildInput overridable.
---
 pkgs/by-name/le/lean4/package.nix | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index ca1ec5ff9e4c..385e5bc2428e 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -9,14 +9,17 @@
   which,
   gmp,
   cadical,
+  cadical' ? cadical.override { version = "2.1.3"; },
   leangz,
   makeWrapper,
   openssl,
   pkg-config,
   libuv,
   enableMimalloc ? true,
+  fetchpatch,
   ctestCheckHook,
   coreutils,
+  curl,
   perl,
   python3,
   tzdata,
@@ -25,13 +28,9 @@
 
   # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
   # obscure issues can arise if the checked-in `stage0` is not up-to-date.
-  leanStage ? 1,
+  leanStage ? 2,
 }:
 
-let
-  cadical' = cadical.override { version = "2.1.3"; };
-in
-
 assert lib.elem leanStage [
   1
   2
@@ -40,7 +39,7 @@ assert lib.elem leanStage [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.35.0";
+  version = "4.36.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -49,15 +48,23 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WjyIRo2BvfnNq13r+YSnTc6VaYupKJIsgfQhFBMa0aU=";
+    hash = "sha256-9SOI50OuqCknfsJGGpIyzaDRDGADqsJza+5iWbeFmzc=";
   };
 
   patches = [
     # Darwin's stdenv uses GNU sed and the GNU coreutils
     ./macos-test-flags-gnu.patch
+
+    # Don't export `libcadical.a`'s symbols in Lean's shared libraries
+    (fetchpatch {
+      name = "cadical-no-reexport.patch";
+      url = "https://github.com/leanprover/lean4/commit/f6e08dbb2bc5e4f297d1a219f4da17d0abafde4d.patch";
+      hash = "sha256-MpXrHmGBWgEUX7E460fJX9CPfDoT5QEk4a1npCzVqJg=";
+    })
   ];
 
   postPatch = ''
+    chmod +x tests/lake/tests/samply/mock-samply.py
     patchShebangs --build stage0/src/bin/ src/bin/ tests/
 
     substituteInPlace src/lean.mk.in \
@@ -86,16 +93,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    cadical'
     gmp
     libuv
     openssl
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/lean \
-      --prefix PATH : ${cadical'}/bin
-  '';
-
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
   mimalloc-src = fetchFromGitHub {
@@ -113,6 +116,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
   # the flags to each stage otherwise.
   cmakeFlags = [
+    "-DCADICAL_INCLUDE_DIR=${lib.getDev cadical'}/include"
+    "-DCADICAL_LIB=${lib.getLib cadical'}/lib/libcadical.a"
+
     "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
     "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
 
@@ -141,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     ctestCheckHook
+    curl # Needed by tests/lake/tests/samply/test.sh
     perl
     python3
     tzdata
