From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/67] rocmPackages_10.miopen: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:40 +0000
Message-ID: <598757.patch.0ca79c56a6c5@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/0ca79c56a6c567dc2f38b9781afed7778ceb0b7c
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130540.xG-lOjaBkLnFIpPa0dJLgIIM6ZLMIAxoFfnFf3e5rus@z>

Note: frugally-deep required updating for miopen tests to succeed.
---
 pkgs/development/rocm-modules/10/default.nix  |  20 ++-
 .../rocm-modules/10/miopen/default.nix        | 121 +++++++++---------
 .../rocm-modules/10/miopen/update.sh          |   6 +-
 3 files changed, 81 insertions(+), 66 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 41330bbc2ee4..6ffd703e3bf8 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -3,7 +3,7 @@
   config,
   callPackage,
   newScope,
-  #boost179,
+  boost179,
   #opencv,
   python3Packages,
   openmpi,
@@ -178,11 +178,21 @@ let
 
       half = self.callPackage ./half { };
 
-      #miopen = self.callPackage ./miopen {
-      #  boost = boost179.override { enableStatic = true; };
-      #};
+      miopen = self.callPackage ./miopen {
+        # boost > 1.90 may error: https://github.com/ROCm/rocm-libraries/issues/9620
+        boost = boost179.override { enableStatic = true; };
+        frugally-deep = pkgs.frugally-deep.overrideAttrs(old: rec {
+          version = "0.15.31";
+          src = pkgs.fetchFromGitHub {
+            owner = "Dobiasd";
+            repo = "frugally-deep";
+            rev = "v${version}";
+            hash = "sha256-IPRp+L5pj+8LXgQqCJXHFfZ97Tm61auSIummPwfY8z8=";
+          };
+        });
+      };
 
-      #miopen-hip = self.miopen;
+      miopen-hip = self.miopen;
 
       #migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
 
diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
index f9e25ea64a0d..db13942aa694 100644
--- a/pkgs/development/rocm-modules/10/miopen/default.nix
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
-  fetchpatch,
   fetchurl,
   runCommand,
   pkg-config,
@@ -18,6 +17,7 @@
   hipblaslt,
   clr,
   composable_kernel,
+  # requires update post 10.2 https://github.com/ROCm/TheRock/pull/10010
   frugally-deep,
   rocm-docs-core,
   half,
@@ -34,22 +34,33 @@
   gtest,
   rocm-comgr,
   roctracer,
-  python3Packages,
+  python3,
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
-  buildDocs ? false, # Needs internet because of rocm-docs-core
+  buildDocs ? false, # TODO: requires sphinxcontrib.datatemplates not currently packaged
   buildTests ? false,
   # composable_kernel only works with gfx9* targets
   withComposableKernel ? !composable_kernel.meta.broken,
+  # for tests
+  miopen,
 }:
 
 let
   # FIXME: cmake files need patched to include this properly
-  cFlags = "-Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
-  version = "7.2.4";
+  cFlags = toString [
+    "-Wno-documentation-pedantic"
+    "--offload-compress"
+    "-I${hipblas-common}/include"
+    "-I${hipblas}/include"
+    "-I${roctracer}/include"
+    "-I${nlohmann_json}/include"
+    "-I${sqlite.dev}/include"
+    "-I${rocrand}/include"
+  ];
+  version = "10.0";
 
-  # Targets outside this list will get
-  # error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
+  # https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/miopen/CMakeLists.txt#L729
   supportedTargets = lib.intersectLists [
+    "gfx803"
     "gfx900"
     "gfx906"
     "gfx908"
@@ -57,13 +68,8 @@ let
     "gfx942"
     "gfx950"
     "gfx1030"
-    "gfx1031"
     "gfx1100"
-    "gfx1101"
     "gfx1102"
-    "gfx1150"
-    "gfx1151"
-    "gfx1200"
     "gfx1201"
   ] gpuTargets;
 
@@ -120,42 +126,30 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit version;
-  pname = "miopen";
+  pname = "miopen${clr.gpuArchSuffix}";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/miopen"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-plZpBTbEBVMa5CasjfbUsu45xP/BYstrEpWKK2H7QQ4=";
+    hash = "sha256-8Ksw1v/nkSSS8ecWJ7CaRnK4JX1Kn6+EMg8GrTzSzhA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/miopen";
 
-  env.CFLAGS = cFlags;
-  env.CXXFLAGS = cFlags;
+  env = {
+    CFLAGS = cFlags;
+    ROCM_PATH = clr;
+    CXXFLAGS = cFlags;
+    LD_LIBRARY_PATH = lib.makeLibraryPath [ rocm-runtime ];
+  };
 
-  # Find zstd and add to target. Mainly for torch.
   patches = [
     ./skip-preexisting-dbs.patch
-    (fetchpatch {
-      url = "https://github.com/ROCm/MIOpen/commit/e608b4325646afeabb5e52846997b926d2019d19.patch";
-      hash = "sha256-oxa3qlIC2bzbwGxrQOZXoY/S7CpLsMrnWRB7Og0tk0M=";
-    })
-    (fetchpatch {
-      url = "https://github.com/ROCm/MIOpen/commit/3413d2daaeb44b7d6eadcc03033a5954a118491e.patch";
-      hash = "sha256-ST4snUcTmmSI1Ogx815KEX9GdMnmubsavDzXCGJkiKs=";
-    })
-    (fetchpatch {
-      # [miopen] Extend HIP ISA compatibility
-      name = "Extend-MIOpen-ISA-compatibility.patch";
-      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/02f0fedffdc197f146dd45f41e10990a00cde3ee.patch";
-      hash = "sha256-My32iZw75rvB4fyvUJJ2kw2bU9/39awGteFGjzijixw=";
-      relative = "projects/miopen";
-    })
   ];
 
   outputs = [
@@ -168,8 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
   enableParallelBuilding = true;
-  env.ROCM_PATH = clr;
-  env.LD_LIBRARY_PATH = lib.makeLibraryPath [ rocm-runtime ];
 
   nativeBuildInputs = [
     pkg-config
@@ -192,6 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
     roctracer
     rocrand
     hipblaslt
+    python3
   ]
   ++ lib.optionals withComposableKernel [
     composable_kernel
@@ -201,9 +194,9 @@ stdenv.mkDerivation (finalAttrs: {
     doxygen
     sphinx
     rocm-docs-core
-    python3Packages.sphinx-rtd-theme
-    python3Packages.breathe
-    python3Packages.myst-parser
+    python3.pkgs.sphinx-rtd-theme
+    python3.pkgs.breathe
+    python3.pkgs.myst-parser
   ]
   ++ lib.optionals buildTests [
     gtest
@@ -211,35 +204,35 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
-    "-DGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
-    "-DGPU_ARCHS=${lib.concatStringsSep ";" supportedTargets}"
-    "-DCMAKE_VERBOSE_MAKEFILE=ON"
-    "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
+    (lib.cmakeFeature "GPU_TARGETS" "${lib.concatStringsSep ";" supportedTargets}")
+    (lib.cmakeFeature "GPU_ARCHS" "${lib.concatStringsSep ";" supportedTargets}")
+    (lib.cmakeFeature "CMAKE_VERBOSE_MAKEFILE" "ON")
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${clr}/hip/cmake")
 
     # needs to stream to stdout so bzcat rather than bunzip2
-    "-DUNZIPPER=${bzip2}/bin/bzcat"
+    (lib.cmakeFeature "UNZIPPER" "${bzip2}/bin/bzcat")
 
-    "-DCMAKE_C_COMPILER=amdclang"
-    "-DCMAKE_CXX_COMPILER=amdclang++"
-    "-DROCM_PATH=${clr}"
-    "-DHIP_ROOT_DIR=${clr}"
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "amdclang")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "amdclang++")
+    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+    (lib.cmakeFeature "HIP_ROOT_DIR" "${clr}")
     (lib.cmakeBool "MIOPEN_USE_ROCBLAS" true)
     (lib.cmakeBool "MIOPEN_USE_HIPBLASLT" true)
     (lib.cmakeBool "MIOPEN_USE_COMPOSABLEKERNEL" withComposableKernel)
     (lib.cmakeBool "MIOPEN_USE_HIPRTC" true)
     (lib.cmakeBool "MIOPEN_USE_COMGR" true)
-    "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${clr}")
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DMIOPEN_BACKEND=HIP"
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "MIOPEN_BACKEND" "HIP")
   ]
   ++ lib.optionals buildTests [
-    "-DBUILD_TESTS=ON"
-    "-DMIOPEN_TEST_ALL=ON"
+    (lib.cmakeFeature "BUILD_TESTING" "ON")
+    (lib.cmakeFeature "MIOPEN_TEST_ALL" "ON")
+    (lib.cmakeFeature "THEROCK_SUBPROJECT_TARGET" "miopen")
   ];
 
   postPatch = ''
@@ -252,8 +245,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs test src/composable_kernel fin utils install_deps.cmake
 
-    substituteInPlace src/comgr.cpp \
-      --replace-fail '"/opt/rocm"' '"${hiprtcCompileRocmPath}"'
+    # MIOpen builds -Werror, but the ROCm 10 clang + C++20 emit new warnings not covered
+    substituteInPlace cmake/EnableCompilerWarnings.cmake \
+      --replace-fail '-Werror' '-Wno-error'
+
+    # default OFF, matching MIOPEN_STANDALONE_BUILD=OFF
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'if(NOT CMAKE_TOOLCHAIN_FILE AND NOT DEFINED ENV{CMAKE_TOOLCHAIN_FILE})' 'if(FALSE)'
   ''
   + linkKDBsTo "src/kernels"
   + ''
@@ -261,13 +259,17 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + linkKDBsTo "build/share/miopen/db";
 
+  # avoid double calling make check
+  doCheck = false;
+
   # Unfortunately, it seems like we have to call make on these manually
   postBuild =
     lib.optionalString buildDocs ''
       python -m sphinx -T -E -b html -d _build/doctrees -D language=en ../docs _build/html
     ''
     + lib.optionalString buildTests ''
-      make -j$NIX_BUILD_CORES check
+      # make check requires access to a gpu
+      make -j$NIX_BUILD_CORES miopen-tests
     '';
 
   postInstall = ''
@@ -322,12 +324,15 @@ stdenv.mkDerivation (finalAttrs: {
     # expensive Instinct GPUs
     # If MIOpen stops embedding .tn.model files the test will also fail, and can be deleted,
     # likely along with the frugally-deep dependency
+    # TODO: fails
     can-load-models = callPackage ./test-frugally-deep-model-loading.nix {
       inherit (finalAttrs) src version;
       inherit frugally-deep nlohmann_json;
     };
+    miopenTested = miopen.override{ buildTests = true; };
   };
   passthru.updateScript = ./update.sh;
+  passthru.supportedTargets = supportedTargets;
 
   meta = {
     description = "Machine intelligence library for ROCm";
diff --git a/pkgs/development/rocm-modules/10/miopen/update.sh b/pkgs/development/rocm-modules/10/miopen/update.sh
index 8e2e92585760..2741e9c70ebc 100755
--- a/pkgs/development/rocm-modules/10/miopen/update.sh
+++ b/pkgs/development/rocm-modules/10/miopen/update.sh
@@ -7,8 +7,8 @@ gh_curl() { curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sf "$@"; }
 
 version="${1:-$(gh_curl "https://api.github.com/repos/ROCm/rocm-libraries/releases?per_page=4" \
   | jq -re 'map(.tag_name // .name)
-    | map(select(test("^rocm-[0-9]+\\.[0-9]+(\\.[0-9]+)?$")))
-    | first | ltrimstr("rocm-")')}"
+    | map(select(test("^therock-[0-9]+\\.[0-9]+(\\.[0-9]+)?$")))
+    | first | ltrimstr("therock-")')}"
 
 # main source version
 echo "Updating MIOpen to $version" >&2
@@ -19,7 +19,7 @@ cd "$(dirname "${BASH_SOURCE[0]}")"
 bucket="https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5"
 
 # Fetch directory listing; extract name + download_url for .dvc files
-dvc_entries=$(gh_curl "https://api.github.com/repos/ROCm/rocm-libraries/contents/projects/miopen/src/kernels?ref=rocm-${version}" \
+dvc_entries=$(gh_curl "https://api.github.com/repos/ROCm/rocm-libraries/contents/projects/miopen/src/kernels?ref=therock-${version}" \
   | jq -r '.[] | select(.name | endswith(".kdb.bz2.dvc")) | "\(.name)\t\(.download_url)"')
 
 [[ -n "$dvc_entries" ]] || { echo "No .kdb.bz2.dvc files found, upstream likely changed packaging again" >&2; exit 1; }
