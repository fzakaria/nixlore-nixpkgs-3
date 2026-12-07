From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/67] rocmPackages_10.rpp: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:22 +0000
Message-ID: <598757.patch.e999ac0d1aa7@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/e999ac0d1aa72bf6d41184375d6d3ed1a15af22e
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130522.P0Qs1WgZo1vlXsNDZkvWdIbfAWfesqRS01VcYq32-KI@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  6 ++--
 .../rocm-modules/10/rpp/default.nix           | 35 +++++++++++++------
 .../rocm-modules/10/rpp/fix-imports-cpu.patch | 31 ++++++++++++++++
 3 files changed, 58 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rpp/fix-imports-cpu.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 03244553babb..2e5e7bc6c399 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -182,11 +182,11 @@ let
 
       #migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
 
-      #rpp = self.callPackage ./rpp { };
+      rpp = self.callPackage ./rpp { };
 
-      #rpp-hip = self.rpp.override { useCPU = false; };
+      rpp-hip = self.rpp.override{ useCPU = false; };
 
-      #rpp-cpu = self.rpp.override { useCPU = true; };
+      rpp-cpu = self.rpp.override { useCPU = true; };
 
       #mivisionx = self.callPackage ./mivisionx {
       #  stdenv = origStdenv;
diff --git a/pkgs/development/rocm-modules/10/rpp/default.nix b/pkgs/development/rocm-modules/10/rpp/default.nix
index f43c630e470e..b894ccdb1d1e 100644
--- a/pkgs/development/rocm-modules/10/rpp/default.nix
+++ b/pkgs/development/rocm-modules/10/rpp/default.nix
@@ -10,6 +10,7 @@
   clr,
   openmp,
   boost,
+  gfortran,
   python3Packages,
   buildDocs ? false, # Needs internet
   useCPU ? false,
@@ -17,21 +18,33 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rpp-${if useCPU then "cpu" else "hip"}";
+  pname = "rpp-${if useCPU then "cpu" else "hip"}${clr.gpuArchSuffix}";
 
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rpp";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-6e4JHKFC2dvtSGo9xbQKzIdUwlHB09pr5C/5xHwP3l4=";
+    repo = "rocm-libraries";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rpp"
+      "shared"
+    ];
+    hash = "sha256-IMZs/Llv2WBTP4CbWMhJTgTdTAG8orzjg5TjRDJNh4s=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rpp";
+
+  patches = lib.optionals useCPU [
+    # can be removed when upgrading past this PR
+    # https://github.com/ROCm/rocm-libraries/pull/10042
+    ./fix-imports-cpu.patch
+  ];
 
   nativeBuildInputs = [
     cmake
     rocm-cmake
     clr
+    gfortran
   ]
   ++ lib.optionals buildDocs [
     rocm-docs-core
@@ -52,14 +65,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBACKEND=${if useCPU then "CPU" else "HIP"}"
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ];
 
-  postPatch = lib.optionalString (!useCPU) ''
-    # Bad path
-    substituteInPlace CMakeLists.txt \
-      --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
-  '';
+  # fixes error: 'posix_memalign' is missing exception specification 'noexcept(true)'
+  # during the CPU build. Likely due to rpp adding `-fopenmp` when building without HIP
+  env = lib.optionalAttrs useCPU {
+    CXXFLAGS = "-isystem ${stdenv.cc}/include";
+  };
 
   postBuild = lib.optionalString buildDocs ''
     python3 -m sphinx -T -E -b html -d _build/doctrees -D language=en ../docs _build/html
diff --git a/pkgs/development/rocm-modules/10/rpp/fix-imports-cpu.patch b/pkgs/development/rocm-modules/10/rpp/fix-imports-cpu.patch
new file mode 100644
index 000000000000..5f1e22d395af
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rpp/fix-imports-cpu.patch
@@ -0,0 +1,31 @@
+diff --git a/api/rppdefs.h b/api/rppdefs.h
+index 3927ef37613..7a90a498beb 100644
+--- a/api/rppdefs.h
++++ b/api/rppdefs.h
+@@ -34,7 +34,7 @@ SOFTWARE.
+ #include <stddef.h>
+ 
+ #include <cmath>
+-#ifdef RPP_BACKEND_HIP
++#if RPP_BACKEND_HIP
+ #include <hip/hip_fp16.h>
+ #endif  // RPP_BACKEND_HIP
+ #if __has_include(<half/half.hpp>)
+@@ -66,7 +66,7 @@ typedef halfhpp Rpp16f;
+ /*! \brief RPP maximum channels in audio tensor \ingroup group_rppdefs \page subpage_rppt */
+ #define RPPT_MAX_AUDIO_CHANNELS (16)
+ 
+-#ifdef RPP_BACKEND_HIP
++#if RPP_BACKEND_HIP
+ #include <hip/hip_runtime.h>
+ #define RPP_HOST_DEVICE __host__ __device__
+ 
+@@ -766,7 +766,7 @@ typedef struct {
+     Rpp32f* scratchBufferHost;
+ } memCPU;
+ 
+-#ifdef RPP_BACKEND_HIP
++#if RPP_BACKEND_HIP
+ 
+ /******************** HIP memory typedefs ********************/
+ 
