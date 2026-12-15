From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] lixPackageSets: force llvm stdenvs across all versions
Date: Tue, 15 Dec 2026 22:23:35 +0000
Message-ID: <602979.patch.7af1130f1ddf@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/7af1130f1ddf4a228f34e51f9450fb6584608b05
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222335.CY7Aqtk7WFPa1b4Oma-k8vVfRPqDurnIwWRxd2ddb9g@z>

---
 .../package-management/lix/common-lix.nix     | 35 +++++++------------
 pkgs/tools/package-management/lix/default.nix | 12 +++----
 2 files changed, 17 insertions(+), 30 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index e03cb36a2ddd..c3fe46b0e105 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -80,7 +80,6 @@ assert lib.assertMsg (
 
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   enableStatic ? stdenv.hostPlatform.isStatic,
-  enableStrictLLVMChecks ? true,
   withAWS ?
     lib.meta.availableOn stdenv.hostPlatform aws-c-common
     && !enableStatic
@@ -103,7 +102,6 @@ assert lib.assertMsg (
   storeDir,
 }:
 let
-  isLLVMOnly = lib.versionAtLeast version "2.92";
   isLegacyParser = lib.versionOlder version "2.91";
   hasDtraceSupport = lib.versionAtLeast version "2.93";
   parseToYAML = lib.versionAtLeast version "2.93";
@@ -152,10 +150,6 @@ let
     else
       null;
 in
-# gcc miscompiles coroutines at least until 13.2, possibly longer
-# do not remove this check unless you are sure you (or your users) will not report bugs to Lix upstream about GCC miscompilations.
-assert lib.assertMsg (enableStrictLLVMChecks && isLLVMOnly -> stdenv.cc.isClang)
-  "Lix upstream strongly discourage the usage of GCC to compile Lix as there's known miscompilations in important places. If you are a compiler developer, please get in touch with us.";
 stdenv.mkDerivation (finalAttrs: {
   pname = "lix";
 
@@ -174,14 +168,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
-  disallowedReferences =
-    lib.optionals isLLVMOnly [
-      # We don't want the Clang.
-      stdenv.cc.cc
-      # We don't want the underlying GCC neither!
-      stdenv.cc.cc.stdenv.cc.cc
-    ]
-    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.clangStdenv.cc;
+  disallowedReferences = [
+    # We don't want Clang.
+    stdenv.cc.cc
+    # We don't want the underlying GCC neither!
+    stdenv.cc.cc.stdenv.cc.cc
+  ]
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.clangStdenv.cc;
   __structuredAttrs = true;
 
   # dep closure for builtin builders in meson array form for immediate use
@@ -238,12 +231,16 @@ stdenv.mkDerivation (finalAttrs: {
       ]
       ++ lib.optionals usesCapnp [ p.pycapnp ]
     ))
+    rustPlatform.cargoSetupHook
     pkg-config
     flex
     jq
     meson
     ninja
     cmake
+    rustc
+    rust-cbindgen
+    cargo
     # Required for libstd++ assertions that leaks inside of the final binary.
     removeReferencesTo
 
@@ -253,12 +250,6 @@ stdenv.mkDerivation (finalAttrs: {
     jq
     lsof
   ]
-  ++ lib.optionals isLLVMOnly [
-    rustc
-    rust-cbindgen
-    cargo
-    rustPlatform.cargoSetupHook
-  ]
   ++ lib.optionals isLegacyParser [ bison ]
   ++ lib.optionals enableDocumentation [
     (lib.getBin lowdown-unsandboxed)
@@ -377,9 +368,7 @@ stdenv.mkDerivation (finalAttrs: {
     # LTO is disabled on:
     # - static builds (strange linkage errors)
     # - darwin builds (install test failures. see fj#568 & fj#832)
-    (lib.mesonBool "b_lto" (
-      !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isDarwin && (isLLVMOnly || stdenv.cc.isGNU)
-    ))
+    (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isDarwin))
     (lib.mesonEnable "gc" true)
     (lib.mesonBool "enable-tests" true)
     (lib.mesonBool "enable-docs" enableDocumentation)
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index f2839846d3c0..f6138a5c8053 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   config,
-  stdenv,
   makeScopeWithSplicing',
   generateSplicesForMkScope,
   aws-sdk-cpp,
@@ -47,10 +46,6 @@ let
       # Starting with 2.93, `nix-eval-jobs` lives in the `lix` repository.
       nix-eval-jobs-args ? { inherit (lix-args) version src; },
     }:
-    let
-      # GCC 13.2 is known to miscompile Lix coroutines (introduced in 2.92).
-      lixStdenv = if lib.versionAtLeast lix-args.version "2.92" then clangStdenv else stdenv;
-    in
     makeScopeWithSplicing' {
       otherSplices = generateSplicesForMkScope [
         "lixPackageSets"
@@ -96,7 +91,10 @@ let
           # dependencies, and that uses the new scope's `self.callPackage` so
           # that `nix-eval-jobs` can be built against the correct `lix` version.
           lix = self.callPackage (callPackage ./common-lix.nix lix-args) {
-            stdenv = lixStdenv;
+            # gcc miscompiles coroutines at least until 13.2, possibly longer
+            # do not remove this unless you are sure you (or your users) will not report
+            # bugs to Lix upstream about GCC miscompilations.
+            stdenv = clangStdenv;
           };
 
           nixos-anywhere = nixos-anywhere.override {
@@ -128,7 +126,7 @@ let
           };
 
           nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
-            stdenv = lixStdenv;
+            stdenv = clangStdenv;
           };
 
           nix-fast-build = nix-fast-build.override {
