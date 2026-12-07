From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/67] rocmPackages_10.migraphx: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:41 +0000
Message-ID: <598757.patch.1c1c977debae@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/1c1c977debaeed74dafea5187d93e2ea045625a5
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130541.xsJU_c_4G10A9mPG0zt5jAyHPeJpIRUil2RxesFuV2c@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/migraphx/default.nix      | 24 ++++++++++++++-----
 .../migraphx/fix-missing-cmake-function.patch | 15 ++++++++++++
 3 files changed, 34 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/migraphx/fix-missing-cmake-function.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 6ffd703e3bf8..1bee0f7ca395 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -194,7 +194,7 @@ let
 
       miopen-hip = self.miopen;
 
-      #migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
+      migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
 
       rpp = self.callPackage ./rpp { };
 
diff --git a/pkgs/development/rocm-modules/10/migraphx/default.nix b/pkgs/development/rocm-modules/10/migraphx/default.nix
index dfa8bd5ea457..5ab0363e1f48 100644
--- a/pkgs/development/rocm-modules/10/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/10/migraphx/default.nix
@@ -14,6 +14,7 @@
   hipblas,
   hipblaslt,
   rocmlir,
+  rocm-docs-core,
   miopen,
   protobuf,
   abseil-cpp,
@@ -24,6 +25,7 @@
   sqlite,
   # TODO(@LunNova): Swap to `onednn` once v3 is supported
   # Upstream issue: https://github.com/ROCm/AMDMIGraphX/issues/4351
+  # Upstream PR: https://github.com/ROCm/AMDMIGraphX/pull/5489
   onednn_2,
   blaze,
   texliveSmall,
@@ -33,9 +35,11 @@
   ghostscript,
   python3Packages,
   writableTmpDirAsHomeHook,
-  buildDocs ? false,
+  buildDocs ? false, # TODO: requires sphinx_collapse which is currently not packaged
   buildTests ? false,
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
+  # for tests
+  migraphx,
 }:
 
 let
@@ -64,8 +68,8 @@ let
   );
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "migraphx";
-  version = "7.2.4";
+  pname = "migraphx${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -81,9 +85,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "AMDMIGraphX";
     tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-oDVJn2vwSoLxrA5ynRduZ3uRR8XhBa0pAf3Vyx7o3HE=";
+    hash = "sha256-1mpNIW2uENv++vwfqR8qTXvti5pogwv5MVeWqlyMwzo=";
   };
 
+  patches = [
+    # rocm_add_version_resource does not exist in rocm-cmake until after 10.1+
+    ./fix-missing-cmake-function.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -100,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.sphinx-rtd-theme
     python3Packages.breathe
     writableTmpDirAsHomeHook
+    rocm-docs-core
   ];
 
   buildInputs = [
@@ -186,8 +196,9 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString buildTests ''
       mkdir -p $test/bin
-      mv bin/test_* $test/bin
-      patchelf $test/bin/test_* --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE"
+      mv $out/bin/migraphx-* $test/bin
+      patchelf $test/bin/migraphx-* --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE"
+      rmdir $out/bin
     '';
 
   passthru.impureTests = {
@@ -197,6 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.migraphxTested = migraphx.override{ buildTests = true; buildDocs = false; };
 
   meta = {
     description = "AMD's graph optimization engine";
diff --git a/pkgs/development/rocm-modules/10/migraphx/fix-missing-cmake-function.patch b/pkgs/development/rocm-modules/10/migraphx/fix-missing-cmake-function.patch
new file mode 100644
index 000000000000..ace5fe7b39d0
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/migraphx/fix-missing-cmake-function.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5e8b0365f..558b7337c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -60,6 +60,10 @@ include(DetectPackageBackend)
+ detect_package_backend()
+ 
+ find_package(ROCmCMakeBuildTools REQUIRED)
++if(NOT COMMAND rocm_add_version_resource)
++  function(rocm_add_version_resource)
++  endfunction()
++endif()
+ find_package(Threads REQUIRED)
+ 
+ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
