From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/67] rocmPackages_10.clr/roctracer: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:55 +0000
Message-ID: <598757.patch.bdabbd86810e@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/bdabbd86810e68d9e03f8490d12f1082450d132a
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130455.cWum8DbTYnYrZG6vPonmzs4T5ggU4zU8N-6aztfdEIA@z>

Notes:
- roctracer included in commit as it forms a dependency cycle with clr
- opencl-cts updated with overrideAttrs as it's shared with /7
- spirv impuretest currently does not pass, invesigation required for
  updating
- compatibility list updated to 10.0
---
 .../rocm-modules/10/clr/default.nix           | 34 +++++---
 .../rocm-modules/10/clr/test-opencl-cts.nix   | 15 +++-
 pkgs/development/rocm-modules/10/default.nix  | 78 +++++++++----------
 .../rocm-modules/10/roctracer/default.nix     | 46 ++++++-----
 4 files changed, 97 insertions(+), 76 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/clr/default.nix b/pkgs/development/rocm-modules/10/clr/default.nix
index 554c76d845c0..bf3f634303ce 100644
--- a/pkgs/development/rocm-modules/10/clr/default.nix
+++ b/pkgs/development/rocm-modules/10/clr/default.nix
@@ -70,7 +70,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -83,12 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/clr"
       "shared"
     ];
-    hash = "sha256-//cQBKlSB9uSP4fBgJpI1FxnqlzyQN913CHVGa2tqv8=";
+    hash = "sha256-MKgP9xrSz/1cRrBYUR669wja6XojKOj5Qp/GEvaUM7Q=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/clr";
 
@@ -212,6 +212,11 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${rocminfo}/bin/* $out/bin
     ln -s ${rocm-core}/include/* $out/include/
 
+    # Upstream installs opencl in /etc to support their CI, remove it from $out
+    # https://github.com/ROCm/rocm-systems/blob/therock-10.1/projects/clr/opencl/CMakeLists.txt#L124-L143
+    rm -r $out/etc/OpenCL  $out/etc/ld.so.conf.d
+    rmdir $out/etc
+
     # Replace rocm-opencl-icd functionality
     mkdir -p $icd/etc/OpenCL/vendors
     echo "$out/lib/libamdocl64.so" > $icd/etc/OpenCL/vendors/amdocl64.icd
@@ -238,33 +243,37 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     # All known and valid general GPU targets
     # We cannot use this for each ROCm library, as each defines their own supported targets
-    # See: https://github.com/ROCm/ROCm/blob/77cbac4abab13046ee93d8b5bf410684caf91145/README.md#library-target-matrix
+    # See:
+    # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950
+    # https://github.com/ROCm/rocm-docs/blob/docs/10.0.0/docs/data/gpus.yaml
     gpuTargets = lib.forEach [
       # "9-generic" # can handle all Vega variants
-      "900" # MI25, Vega 56/64
+      # "900" # MI25, Vega 56/64
       # "902" # Vega 8
       # "909" # Renoir Vega APU
       # "90c" # Renoir Vega APU
       # Past this point cards need their own kernels for perf despite gfx9-generic compat
-      "906" # MI50/60, Radeon VII - adds dot product & mixed precision FMA ops
-      "908" # MI100 - adds MFMA (matrix fused multiply-add) ops
+      #"906" # MI50/60, Radeon VII - adds dot product & mixed precision FMA ops
+      #"908" # MI100 - adds MFMA (matrix fused multiply-add) ops
       "90a" # MI210/MI250 - additional MFMA variants
       # "9-4-generic" - since only 942 is valid for 6.4 target it directly
       # 940/1 - never released publicly, maybe HPE cray specific MI3xx?
       "942" # MI300A/X, MI325X
       "950" # MI350X, MI355X
       # "10-1-generic" # fine for all RDNA1 cards
-      "1010"
+      #"1010"
       # "10-3-generic"
       "1030" # W6800, various Radeon cards
       # 1100 through 1103 = RDNA3
       # "11-generic" # will handle 7600, hopefully ryzen AI series iGPUs
-      "1100"
-      "1101"
-      "1102"
+      "1100" # RX 7900
+      "1101" # RX 7700/7800
+      "1102" # RX 7600
       "1103" # RDNA3 iGPU like Radeon 780M
       "1150" # Strix Point
       "1151" # Strix Halo
+      "1152" # Kraken Point/Gorgon Point
+      "1153" # Gorgon Point
       # "12-generic"
       "1200" # RX 9060
       "1201" # RX 9070 + XT
@@ -275,7 +284,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = rocmUpdateScript { inherit finalAttrs; };
 
     impureTests = {
-      # bash $(nix-build -A rocmPackages.clr.impureTests.rocm-smi)
+      # bash $(nix-build -A rocmPackages<version>.clr.impureTests.rocm-smi)
+      # run from nixpkgs root directory
       rocm-smi = callPackage ./test-rocm-smi.nix {
         inherit rocm-smi;
         clr = finalAttrs.finalPackage;
diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
index 77929531f900..b78216b5c768 100644
--- a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
+++ b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
@@ -3,6 +3,7 @@
   makeImpureTest,
   opencl-cts,
   clr,
+  fetchFromGitHub,
 }:
 
 makeImpureTest {
@@ -15,7 +16,19 @@ makeImpureTest {
     "/dev/kfd"
   ];
 
-  nativeBuildInputs = [ opencl-cts ];
+  nativeBuildInputs = [
+    opencl-cts.overrideAttrs
+    (old: rec {
+      version = "2026-10-21-00";
+
+      src = fetchFromGitHub {
+        owner = "KhronosGroup";
+        repo = "OpenCL-CTS";
+        rev = "v${version}";
+        hash = "sha256-wFsmS+PxQJMZxqKGUUU0ZatLH6WAv/h0zeovMUiTjtM=";
+      };
+    })
+  ];
   OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
 
   testScript = ''
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index ebfde23f937f..9e7cff60d417 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -65,11 +65,11 @@ let
         inherit (self) rocmUpdateScript;
       };
 
-      #  roctracer = self.callPackage ./roctracer { };
+      roctracer = self.callPackage ./roctracer { };
 
       hip-common = self.callPackage ./hip-common { };
 
-      #  clr = self.callPackage ./clr { };
+      clr = self.callPackage ./clr { };
     }
     ## packages ##
     // {
@@ -308,43 +308,43 @@ let
       ''; # Added 2024-3-24
     }
   );
-  #scopeForArches =
-  #  arches:
-  #  outer.overrideScope (
-  #    _final: prev: {
-  #      clr = prev.clr.override {
-  #        localGpuTargets = arches;
-  #      };
-  #    }
-  #  );
+  scopeForArches =
+    arches:
+    outer.overrideScope (
+      _final: prev: {
+        clr = prev.clr.override {
+          localGpuTargets = arches;
+        };
+      }
+    );
 in
 outer
-#// lib.genAttrs outer.clr.gpuTargets (arch: scopeForArches [ arch ])
-#// {
-#  # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950
-#  # https://github.com/ROCm/rocm-docs/blob/docs/10.0.0/docs/data/gpus.yaml
-#  gfx9 = scopeForArches [
-#    "gfx908"
-#    "gfx90a"
-#    "gfx942"
-#    "gfx950"
-#  ];
-#  gfx10 = scopeForArches [
-#    "gfx1030"
-#  ];
-#  gfx11 = scopeForArches [
-#    "gfx1100"
-#    "gfx1101"
-#    "gfx1102"
-#    "gfx1103"
-#    "gfx1150"
-#    "gfx1151"
-#    "gfx1152"
-#    "gfx1153"
-#  ];
-#  gfx12 = scopeForArches [
-#    "gfx1200"
-#    "gfx1201"
-#  ];
-#}
+// lib.genAttrs outer.clr.gpuTargets (arch: scopeForArches [ arch ])
+// {
+  # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950
+  # https://github.com/ROCm/rocm-docs/blob/docs/10.0.0/docs/data/gpus.yaml
+  gfx9 = scopeForArches [
+    "gfx908"
+    "gfx90a"
+    "gfx942"
+    "gfx950"
+  ];
+  gfx10 = scopeForArches [
+    "gfx1030"
+  ];
+  gfx11 = scopeForArches [
+    "gfx1100"
+    "gfx1101"
+    "gfx1102"
+    "gfx1103"
+    "gfx1150"
+    "gfx1151"
+    "gfx1152"
+    "gfx1153"
+  ];
+  gfx12 = scopeForArches [
+    "gfx1200"
+    "gfx1201"
+  ];
+}
 
diff --git a/pkgs/development/rocm-modules/10/roctracer/default.nix b/pkgs/development/rocm-modules/10/roctracer/default.nix
index 6cc979eb3648..b13cfe540efa 100644
--- a/pkgs/development/rocm-modules/10/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/10/roctracer/default.nix
@@ -5,7 +5,6 @@
   rocmUpdateScript,
   cmake,
   clr,
-  rocm-device-libs,
   libxml2,
   doxygen,
   graphviz,
@@ -13,13 +12,16 @@
   libbacktrace,
   rocm-runtime,
   python3Packages,
+  llvm,
   buildDocs ? false, # Nothing seems to be generated, so not making the output
   buildTests ? false,
+  # for test
+  roctracer,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -34,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/roctracer"
       "shared"
     ];
-    hash = "sha256-Ps9b/MMdxXthGV96ZDg0kZGPdmn7Sy5if1a/Fjx2fEE=";
+    hash = "sha256-+2PWQW3EKy2jgjD00ha1nxmvoy0DnOL3ykx33JOYg8E=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/roctracer";
 
@@ -57,10 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
     libbacktrace
     python3Packages.python
     python3Packages.cppheaderparser
+  ] ++ lib.optionals buildTests [
+    llvm.clang-unwrapped
+    llvm.llvm
   ];
 
   cmakeFlags = [
-    "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
+    "-DROCM_PATH=${clr}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
@@ -73,26 +78,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-Wno-error=array-bounds"
   ];
 
-  postPatch = ''
-    export HIP_DEVICE_LIB_PATH=${rocm-device-libs}/amdgcn/bitcode
-  ''
-  + lib.optionalString (!buildTests) ''
+  postPatch = lib.optionalString (!buildTests) ''
     substituteInPlace CMakeLists.txt \
       --replace "add_subdirectory(test)" ""
   '';
 
-  # Tests always fail, probably need GPU
-  # doCheck = buildTests;
-
-  postInstall =
-    lib.optionalString buildDocs ''
-      mkdir -p $doc
-    ''
-    + lib.optionalString buildTests ''
-      mkdir -p $test/bin
-      # Not sure why this is an install target
-      find $out/test -executable -type f -exec mv {} $test/bin \;
-      rm $test/bin/{*.sh,*.py}
+  postInstall = lib.optionalString buildTests ''
+    mkdir -p $test/bin
+    mv $out/share/roctracer $test/bin
+    find $test/bin/roctracer/test -maxdepth 1 -type f ! -name '*.py' -exec \
       patchelf --set-rpath $out/lib:${
         lib.makeLibraryPath (
           finalAttrs.buildInputs
@@ -102,11 +96,15 @@ stdenv.mkDerivation (finalAttrs: {
             rocm-runtime
           ]
         )
-      } $test/bin/*
-      rm -rf $out/test
-    '';
+      } {} +
+    rmdir $out/share
+  '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.roctracerTested = roctracer.override {
+    buildTests = true;
+    buildDocs = true;
+  };
 
   meta = {
     description = "Tracer callback/activity library";
