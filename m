From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Tue, 01 Dec 2026 15:42:16 +0000
Message-ID: <596152.patch.dcb50c41eaab@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/dcb50c41eaabcfa245889253cdf9451cba86cb0c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201154216.8dqlnYUfzW6Oc8ydqIfK_nJSh7iC6A4vTv9EX4rQgWA@z>

---
 pkgs/applications/emulators/wine/base.nix     |   3 +
 .../emulators/wine/llvm-mingw.nix             | 105 ++++++++++--------
 2 files changed, 60 insertions(+), 48 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 2e22b5077888..e02bb8a788b7 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -302,6 +302,9 @@ stdenv.mkDerivation (
     # Just here to avoid rebuilds for now.
     env.NIX_CFLAGS_COMPILE = "";
 
+    # Wine uses, e.g., `arm64ec-windows` instead of `arm64ec-w64-mingw32`, which causes tons of wrapper warnings.
+    env.NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = stdenv.hostPlatform.isAarch64;
+
     # Don't shrink the ELF RPATHs in order to keep the extra RPATH
     # elements specified above.
     dontPatchELF = true;
diff --git a/pkgs/applications/emulators/wine/llvm-mingw.nix b/pkgs/applications/emulators/wine/llvm-mingw.nix
index 78ce2530b964..9ee04f598806 100644
--- a/pkgs/applications/emulators/wine/llvm-mingw.nix
+++ b/pkgs/applications/emulators/wine/llvm-mingw.nix
@@ -1,69 +1,78 @@
 {
   lib,
+  buildEnv,
+  llvmPackages_23,
+  lndir,
+  pkgsCross,
   stdenvNoCC,
-  fetchurl,
-  autoPatchelfHook,
-  zlib,
-  stdenv,
 }:
 
-# Used as a workaround for mingw-ucrt-aarch64.
-# compiler-rt due to pthread.h not being found during cross-build.
-
 let
-  version = "20260421";
+  mingwPkgsCross = [
+    pkgsCross.mingw-ucrt-i686-llvm
+    pkgsCross.mingw-ucrt-x86_64-llvm
+    pkgsCross.mingw-ucrt-aarch64
+    pkgsCross.mingw-ucrt-arm64ec
+  ];
 
-  hostArch =
-    if stdenv.hostPlatform.isAarch64 then
-      "aarch64"
-    else if stdenv.hostPlatform.isx86_64 then
-      "x86_64"
-    else
-      throw "llvm-mingw: unsupported host platform ${stdenv.hostPlatform.system}";
+  mkSysroot =
+    cross:
+    let
+      # FIXME:  Using `llvmPackages_23` due to bugs in ARM64EC support. Once LLVM 23 is the default, use `llvmPackages`.
+      inherit (cross.llvmPackages_23) stdenv;
+      inherit (cross.windows) pthreads;
+      triple = cross.stdenv.hostPlatform.config;
+    in
+    buildEnv {
+      name = "${triple}-sysroot";
 
-  hashes = {
-    aarch64 = "sha256-6c+lqTKQy4Utxaa5DM3iVUA6YzMmSL4XFHDKPBrTeCg=";
-    x86_64 = "sha256-+LjM53mv/qtHvK7Gzm6edosWYJSjZhI+9kstCzicwSE=";
-  };
+      paths = [
+        pthreads
+        stdenv.cc
+        stdenv.cc.bintools
+        stdenv.cc.libc
+        stdenv.cc.libcxx
+      ];
+
+      pathsToLink = [
+        "/bin"
+        "/include"
+        "/lib"
+      ];
+      ignoreCollisions = true;
+    };
 in
 stdenvNoCC.mkDerivation {
-  pname = "llvm-mingw-${hostArch}";
-  inherit version;
+  pname = "llvm-mingw";
+  version = llvmPackages_23.release_version;
 
-  src = fetchurl {
-    url = "https://github.com/mstorsjo/llvm-mingw/releases/download/${version}/llvm-mingw-${version}-ucrt-ubuntu-22.04-${hostArch}.tar.xz";
-    hash = hashes.${hostArch};
-  };
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc) # libstdc++
-    zlib
-  ];
+  strictDeps = true;
 
-  dontConfigure = true;
-  dontBuild = true;
+  nativeBuildInputs = [ lndir ];
 
-  installPhase = ''
-    runHook preInstall
+  sysroots = lib.listToAttrs (
+    map (pkgs: {
+      name = pkgs.stdenv.hostPlatform.config;
+      value = mkSysroot pkgs;
+    }) mingwPkgsCross
+  );
 
-    mkdir -p $out
-    cp -r * $out/
+  buildCommand = ''
+    mkdir -p "$out/bin"
+    for sysroot in "''${!sysroots[@]}"; do
+      mkdir -p "$out/$sysroot"
+      lndir ''${sysroots[$sysroot]} "$out/$sysroot"
+      mv "$out/$sysroot/bin"/$sysroot* "$out/bin"
+    done
 
-    runHook postInstall
+    lndir ${llvmPackages_23.lld}/bin "$out/bin"
   '';
 
-  autoPatchelfIgnoreMissingDeps = [ "*.dll" ];
-  dontStrip = true;
+  __structuredAttrs = true;
 
   meta = {
-    description = "LLVM/Clang/LLD-based mingw-w64 toolchain (prebuilt)";
-    homepage = "https://github.com/mstorsjo/llvm-mingw";
-    license = lib.licenses.zlib;
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    description = "LLVM-based MinGW toolchain for building Wine";
+    inherit (llvmPackages_23.llvm.meta) license;
+    inherit (llvmPackages_23.llvm.meta) platforms;
   };
 }
