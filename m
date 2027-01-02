From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages_10: add spirv support
Date: Sat, 02 Jan 2027 03:49:50 +0000
Message-ID: <610421.patch.43e07b9d54f9@nixpkgs.nixlore.dev>
In-Reply-To: <610421@nixpkgs.nixlore.dev>
References: <610421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610421/commits/43e07b9d54f9f398ca3682423bab71313c63695f
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/10/clr/test-isa-compat.nix   |  2 +-
 .../rocm-modules/10/llvm/default.nix          | 22 ++++++-
 .../10/llvm/spirv-llvm-translator.nix         | 66 +++++++++++++++++++
 .../rocm-modules/10/rocm-comgr/default.nix    |  4 +-
 4 files changed, 91 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/llvm/spirv-llvm-translator.nix

diff --git a/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix b/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix
index 2eca8edbff3d..ef3b84818f83 100644
--- a/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix
+++ b/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix
@@ -49,7 +49,7 @@ let
 in
 makeImpureTest {
   inherit name;
-  testedPackage = "rocmPackages.clr";
+  testedPackage = "rocmPackages_10.clr";
 
   sandboxPaths = [
     "/sys"
diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
index ac0b31e96bac..023fb0e0fa2c 100644
--- a/pkgs/development/rocm-modules/10/llvm/default.nix
+++ b/pkgs/development/rocm-modules/10/llvm/default.nix
@@ -15,7 +15,11 @@
   glibc,
   libffi,
   libxml2,
+  spirv-headers,
+  spirv-tools,
+  cmake,
   removeReferencesTo,
+  callPackage,
   # Build compilers and stdenv suitable for profiling
   # leaving compressed line tables (-g1 -gz) unstripped
   # TODO: Should also apply to downstream packages which use rocmClangStdenv?
@@ -162,6 +166,7 @@ let
         rocm-toolchain
         rocmClangStdenv
         openmp
+        spirv-llvm-translator
         ;
     };
   sysrootCompiler =
@@ -228,7 +233,7 @@ let
         echo 'export CXX=clang++' >> $out/nix-support/setup-hook
       '';
   tablegenUsage = x: !(lib.strings.hasInfix "llvm-tblgen" x);
-  llvmTargetsFlag = "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${
+  llvmTargetsFlag = "-DLLVM_TARGETS_TO_BUILD=AMDGPU;SPIRV;${
     {
       "x86_64" = "X86";
       "aarch64" = "AArch64";
@@ -319,6 +324,13 @@ overrideLlvmPackagesRocm (s: {
       ${old.postFixup or ""}
       find $lib -type f -exec remove-references-to -t ${refsToRemove} {} +
     '';
+    # nixpkgs llvm moves llvm-config into $dev, confusing python3Packages.lit that expects
+    # it and other tools in $out found via LLVM_TOOLS_BINARY_DIR
+    postInstall = ''
+      ${old.postInstall or ""}
+      cp -p $dev/bin/llvm-config $out/bin/
+      remove-references-to -t "$dev" $out/bin/llvm-config
+    '';
     meta = old.meta // llvmMeta;
   });
   lld =
@@ -426,6 +438,8 @@ overrideLlvmPackagesRocm (s: {
         compiler-rt.out
         openmp.out
         openmp.dev
+        # amd-llvm-spirv: spawned by amdgcn-link for --offload-arch=amdgcnspirv
+        spirv-llvm-translator
       ]
       ++ lib.optionals withLibcxx [
         libcxx
@@ -493,4 +507,10 @@ overrideLlvmPackagesRocm (s: {
   # AMD has a separate MLIR impl which we package under rocmPackages.rocmlir
   # It would be an error to rely on the original mlir package from this scope
   mlir = null;
+  spirv-llvm-translator = callPackage ./spirv-llvm-translator.nix {
+    stdenv = stdenvToBuildRocmLlvm;
+    llvm = s.final.llvm;
+    spirv-llvm-translator = s.final.spirv-llvm-translator;
+    inherit version rocmLlvmVersion;
+  };
 })
diff --git a/pkgs/development/rocm-modules/10/llvm/spirv-llvm-translator.nix b/pkgs/development/rocm-modules/10/llvm/spirv-llvm-translator.nix
new file mode 100644
index 000000000000..32c3f2c0627e
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/llvm/spirv-llvm-translator.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  spirv-headers,
+  spirv-tools,
+  llvm,
+  lit,
+  version,
+  rocmLlvmVersion,
+  buildTests ? false,
+  # for tests
+  spirv-llvm-translator,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spirv-llvm-translator";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "SPIRV-LLVM-Translator";
+    tag = "therock-${version}";
+    hash = "sha256-OQi8TBqJ7K3vE5YSQkNtzAinylfd5QQtOUqiFf/ZDQI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    llvm
+    spirv-tools
+  ]
+  ++ lib.optionals buildTests [
+    lit
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "LLVM_DIR" llvm.dev.outPath)
+    (lib.cmakeFeature "BASE_LLVM_VERSION" "${lib.versions.majorMinor rocmLlvmVersion}.0")
+    (lib.cmakeFeature "LLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR" spirv-headers.src.outPath)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "LLVM_SPIRV_INCLUDE_TESTS" buildTests)
+  ]
+  ++ lib.optionals buildTests [
+    (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/lit")
+  ];
+
+  makeFlags = lib.optionals buildTests [
+    "test"
+  ];
+
+  passthru.tests.spirv-llvm-translatorTested = spirv-llvm-translator.override { buildTests = true; };
+
+  meta = {
+    description = "SPIR-V <-> LLVM IR translator (ROCm fork, provides amd-llvm-spirv)";
+    homepage = "https://github.com/ROCm/SPIRV-LLVM-Translator";
+    license = lib.licenses.ncsa;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.rocm ];
+  };
+})
+
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
index 5b8e5b8155a3..bbea21c771db 100644
--- a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
@@ -59,13 +59,15 @@ stdenv.mkDerivation (finalAttrs: {
     llvm.llvm
     llvm.clang-unwrapped
     llvm.lld
+    llvm.spirv-llvm-translator
     rocm-device-libs
     zlib
     zstd
   ];
 
   cmakeFlags = [
-    "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${llvmNativeTarget}"
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "AMDGPU;SPIRV;${llvmNativeTarget}")
+    (lib.cmakeFeature "LLVM_EXTERNAL_SPIRV_LLVM_TRANSLATOR_SOURCE_DIR" llvm.spirv-llvm-translator.src.outPath)
   ];
 
   meta = {
