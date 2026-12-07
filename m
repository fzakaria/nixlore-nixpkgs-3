From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/67] rocmPackages_10.llvm: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:47 +0000
Message-ID: <598757.patch.9abdee718130@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/9abdee7181303c4fce076da7eaf726845fd1ebab
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130447.bRKdm1gQ7f7l8pX-BjhS6_dh3t_GiAf6dNm_2B_iJcg@z>

Add `rocmPackages_10` to top-level. Build llvm and necessary dependencies.

Moved to being based on llvmPackages_23. Removed no longer applicable patches,
rebased patches broken by upstream changes, fixed tblgen references, fixed
internal references to libclang, updated cmake flag sets.
---
 pkgs/development/rocm-modules/10/default.nix  | 642 +++++++++---------
 .../rocm-modules/10/llvm/clang-log-jobs.diff  |  55 +-
 .../rocm-modules/10/llvm/default.nix          | 142 +---
 .../rocm-modules/10/rocm-comgr/default.nix    |  11 +-
 .../fix-ccob-compat-output-filename.patch     |  11 -
 .../10/rocm-device-libs/cmake.patch           |  11 +-
 pkgs/development/rocm-modules/10/update.nix   |  73 +-
 pkgs/top-level/all-packages.nix               |   1 +
 8 files changed, 431 insertions(+), 515 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 3622e9d2cf3e..e6adb0c2edfa 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -1,340 +1,350 @@
 {
-#  lib,
-#  config,
-#  callPackage,
-#  newScope,
-#  boost179,
-#  opencv,
-#  python3Packages,
-#  openmpi,
-#  stdenv,
-#  pkgs,
+  lib,
+  config,
+  callPackage,
+  newScope,
+  #boost179,
+  #opencv,
+  #python3Packages,
+  #openmpi,
+  stdenv,
+  pkgs,
 }:
-{ } # avoid linter breaking
-#
-#let
-#  outer = lib.makeScope newScope (
-#    self:
-#    let
-#      inherit (self) llvm;
-#      origStdenv = stdenv;
-#      pyPackages = python3Packages;
-#      openmpi-orig = openmpi;
-#      rocmClangStdenv = llvm.rocmClangStdenv;
-#    in
-#    {
-#      inherit rocmClangStdenv;
-#      stdenv = rocmClangStdenv;
-#
-#      rocmUpdateScript = self.callPackage ./update.nix { };
-#
-#      ## ROCm ##
-#      llvm = lib.recurseIntoAttrs (
-#        callPackage ./llvm/default.nix {
-#          # rocm-device-libs is used for .src only
-#          # otherwise would cause infinite recursion
-#          inherit (self) rocm-device-libs;
-#        }
-#      );
-#      inherit (self.llvm) rocm-toolchain clang openmp;
-#
-#      rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
-#
-#      rocm-cmake = self.callPackage ./rocm-cmake { stdenv = origStdenv; };
-#
-#      rocm-device-libs = self.callPackage ./rocm-device-libs { };
-#
-#      rocm-runtime = self.callPackage ./rocm-runtime {
-#        stdenv = origStdenv;
-#      };
-#
-#      rocm-comgr = self.callPackage ./rocm-comgr { };
-#
-#      rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
-#
-#      amdsmi = pyPackages.callPackage ./amdsmi {
-#        inherit (self) rocmUpdateScript;
-#      };
-#
-#      rocm-smi = pyPackages.callPackage ./rocm-smi {
-#        inherit (self) rocmUpdateScript;
-#      };
-#
-#      aqlprofile = self.callPackage ./aqlprofile { };
-#
-#      rdc = self.callPackage ./rdc { };
-#
-#      rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { };
-#
-#      hip-common = self.callPackage ./hip-common { };
-#
-#      hipcc = self.callPackage ./hipcc { stdenv = origStdenv; };
-#
-#      # Replaces hip, opencl-runtime, and rocclr
-#      clr = self.callPackage ./clr { };
-#
-#      aotriton = self.callPackage ./aotriton { stdenv = origStdenv; };
-#
-#      hipify = self.callPackage ./hipify {
-#        stdenv = origStdenv;
-#      };
-#
-#      # hsakmt was merged into rocm-runtime
-#      hsakmt = self.rocm-runtime;
-#
-#      rocprofiler = self.callPackage ./rocprofiler {
-#        inherit (llvm) clang;
-#      };
-#      rocprofiler-register = self.callPackage ./rocprofiler-register {
-#        inherit (llvm) clang;
-#      };
-#      rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
-#
-#      rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
-#
-#      rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
-#
-#      roctracer = self.callPackage ./roctracer { };
-#
-#      rocgdb = self.callPackage ./rocgdb { };
-#
-#      rocdbgapi = self.callPackage ./rocdbgapi { };
-#
-#      rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
-#
-#      rocprim = self.callPackage ./rocprim { };
-#
-#      rocsparse = self.callPackage ./rocsparse { };
-#
-#      rocthrust = self.callPackage ./rocthrust { };
-#
-#      rocrand = self.callPackage ./rocrand { };
-#
-#      hiprand = self.callPackage ./hiprand { };
-#
-#      rocfft = self.callPackage ./rocfft { };
-#
-#      mscclpp = self.callPackage ./mscclpp { };
-#
-#      rccl = self.callPackage ./rccl { };
-#
-#      rocshmem = self.callPackage ./rocshmem { };
-#
-#      hipcub = self.callPackage ./hipcub { };
-#
-#      hipsparse = self.callPackage ./hipsparse { };
-#
-#      hipfort = self.callPackage ./hipfort { };
-#
-#      hipfft = self.callPackage ./hipfft { };
-#
-#      hiprt = self.callPackage ./hiprt { };
-#
-#      tensile = pyPackages.callPackage ./tensile {
-#        inherit (self)
-#          rocmUpdateScript
-#          clr
-#          ;
-#      };
-#
-#      rocblas = self.callPackage ./rocblas { };
-#
-#      rocsolver = self.callPackage ./rocsolver { };
-#
-#      rocwmma = self.callPackage ./rocwmma { };
-#
-#      rocalution = self.callPackage ./rocalution { };
-#
-#      rocmlir-rock = self.callPackage ./rocmlir {
-#        buildRockCompiler = true;
-#      };
-#      rocmlir = self.rocmlir-rock;
-#
-#      hipsolver = self.callPackage ./hipsolver { };
-#
-#      hipblas-common = self.callPackage ./hipblas-common { };
-#
-#      hipblas = self.callPackage ./hipblas { };
-#
-#      hipblaslt = self.callPackage ./hipblaslt { };
-#
-#      hipsparselt = self.callPackage ./hipsparselt { };
-#
-#      # hipTensor - Only supports GFX9
-#
-#      composable_kernel_base = self.callPackage ./composable_kernel/base.nix { };
-#      composable_kernel = self.callPackage ./composable_kernel { };
-#
-#      ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
-#        inherit (self) composable_kernel rocm-toolchain;
-#      };
-#
-#      half = self.callPackage ./half { };
-#
-#      miopen = self.callPackage ./miopen {
-#        boost = boost179.override { enableStatic = true; };
-#      };
-#
-#      miopen-hip = self.miopen;
-#
-#      migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
-#
-#      rpp = self.callPackage ./rpp { };
-#
-#      rpp-hip = self.rpp.override { useCPU = false; };
-#
-#      rpp-cpu = self.rpp.override { useCPU = true; };
-#
-#      mivisionx = self.callPackage ./mivisionx {
-#        stdenv = origStdenv;
-#        opencv = opencv.override { enablePython = true; };
-#      };
-#
-#      mivisionx-hip = self.mivisionx.override {
-#        rpp = self.rpp-hip;
-#        useOpenCL = false;
-#        useCPU = false;
-#      };
-#
-#      mivisionx-cpu = self.mivisionx.override {
-#        rpp = self.rpp-cpu;
-#        useOpenCL = false;
-#        useCPU = true;
-#      };
-#
-#      # Even if config.rocmSupport is false we need rocmSupport true
-#      # version of ucc/ucx in openmpi in this package set
-#      openmpi = openmpi-orig.override (
-#        prev:
-#        let
-#          ucx = prev.ucx.override {
-#            enableCuda = false;
-#            enableRocm = true;
-#            rocmPackages = self;
-#          };
-#        in
-#        {
-#          inherit ucx;
-#          ucc = prev.ucc.override {
-#            enableCuda = false;
-#            inherit ucx;
-#          };
-#        }
-#      );
-#      mpi = self.openmpi;
-#
-#      meta = {
-#        # eval all pkgsRocm release attrs with
-#        # nix-eval-jobs --force-recurse pkgs/top-level/release.nix -I . --select "p: p.pkgsRocm" --no-instantiate
-#        release-packagePlatforms =
-#          let
-#            platforms = [
-#              "x86_64-linux"
-#            ];
-#            attrPaths = (builtins.fromJSON (builtins.readFile ../release-attrPaths.json)).attrPaths;
-#          in
-#          lib.foldl' (
-#            acc: path:
-#            if lib.hasAttrByPath (lib.splitString "." path) pkgs then
-#              lib.recursiveUpdate acc (lib.setAttrByPath (lib.splitString "." path) platforms)
-#            else
-#              acc
-#          ) { } attrPaths;
-#      };
-#
-#      rocm-bandwidth-test = self.callPackage ./rocm-bandwidth-test {
-#        rocmPackages = self;
-#      };
-#
-#      rocm-tests = self.callPackage ./rocm-tests {
-#        rocmPackages = self;
-#      };
-#    }
-#    // lib.optionalAttrs config.allowAliases {
-#      rpp-opencl = throw ''
-#        'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
-#        Use 'rpp' or 'rpp-cpu' instead.
-#      ''; # Added 2026-03-08
-#
-#      rocmPath = throw ''
-#        'rocm-path' has been removed. If a ROCM_PATH value is required in nixpkgs please
-#        construct one with the minimal set of required deps.
-#        For convenience use outside of nixpkgs consider one of the entries in
-#        'rocmPackages.meta'.
-#      ''; # Added 2025-09-30
-#
-#      rocm-merged-llvm = throw ''
-#        'rocm-merged-llvm' has been removed.
-#        For 'libllvm' or 'libclang' use 'rocmPackages.llvm.libllvm/clang'.
-#        For a ROCm compiler toolchain use 'rocmPackages.rocm-toolchain'.
-#        If a package uses '$<TARGET_FILE:clang>' in CMake from 'libclang'
-#        it may be necessary to convince it to use 'rocm-toolchain' instead.
-#        'rocm-merged-llvm' avoided this at the cost of significantly bloating closure
-#        size.
-#      ''; # Added 2025-09-30
-#
-#      hsa-amd-aqlprofile-bin = lib.warn ''
-#        'hsa-amd-aqlprofile-bin' has been replaced by 'aqlprofile'.
-#      '' self.aqlprofile; # Added 2025-08-27
-#
-#      triton = throw ''
-#        'rocmPackages.triton' has been removed. Please use python3Packages.triton
-#      ''; # Added 2025-08-24
-#
-#      rocm-thunk = throw ''
-#        'rocm-thunk' has been removed. It's now part of the ROCm runtime.
-#      ''; # Added 2025-3-16
-#
-#      clang-ocl = throw ''
-#        'clang-ocl' has been deprecated upstream. Use ROCm's clang directly.
-#      ''; # Added 2025-3-16
-#
-#      miopengemm = throw ''
-#        'miopengemm' has been deprecated.
-#      ''; # Added 2024-3-3
-#
-#      miopen-opencl = throw ''
-#        'miopen-opencl' has been deprecated.
-#      ''; # Added 2024-3-3
-#
-#      mivisionx-opencl = throw ''
-#        'mivisionx-opencl' has been deprecated.
-#        Other versions of mivisionx are still available.
-#      ''; # Added 2024-3-24
-#    }
-#  );
-#  scopeForArches =
-#    arches:
-#    outer.overrideScope (
-#      _final: prev: {
-#        clr = prev.clr.override {
-#          localGpuTargets = arches;
-#        };
-#      }
-#    );
-#in
-#outer
+
+let
+  outer = lib.makeScope newScope (
+    self:
+    let
+      inherit (self) llvm;
+      origStdenv = stdenv;
+      #pyPackages = python3Packages;
+      #openmpi-orig = openmpi;
+      rocmClangStdenv = llvm.rocmClangStdenv;
+    in
+    ## update script ##
+    {
+      rocmUpdateScript = self.callPackage ./update.nix { };
+    }
+    ## ROCm Compiler ##
+    // {
+      inherit rocmClangStdenv;
+      stdenv = rocmClangStdenv;
+
+      rocm-device-libs = self.callPackage ./rocm-device-libs { };
+
+      llvm = lib.recurseIntoAttrs (
+        callPackage ./llvm/default.nix {
+          # rocm-device-libs is used for .src only
+          # otherwise would cause infinite recursion
+          rocm-device-libs = self.rocm-device-libs;
+        }
+      );
+      inherit (self.llvm) rocm-toolchain clang openmp;
+
+      hipcc = self.callPackage ./hipcc { stdenv = origStdenv; };
+
+      rocm-comgr = self.callPackage ./rocm-comgr { };
+    }
+    ## clr ##
+    // {
+      #  rocm-cmake = self.callPackage ./rocm-cmake { stdenv = origStdenv; };
+
+      #  rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
+
+      #  rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
+
+      #  rocprofiler-register = self.callPackage ./rocprofiler-register {
+      #    inherit (llvm) clang;
+      #  };
+
+      #  rocm-runtime = self.callPackage ./rocm-runtime {
+      #    stdenv = origStdenv;
+      #  };
+
+      #  rocm-smi = pyPackages.callPackage ./rocm-smi {
+      #    inherit (self) rocmUpdateScript;
+      #  };
+
+      #  roctracer = self.callPackage ./roctracer { };
+
+      #  hip-common = self.callPackage ./hip-common { };
+
+      #  clr = self.callPackage ./clr { };
+    }
+    ## packages ##
+    // {
+
+      #amdsmi = pyPackages.callPackage ./amdsmi {
+      #  inherit (self) rocmUpdateScript;
+      #};
+
+      #aqlprofile = self.callPackage ./aqlprofile { };
+
+      #rdc = self.callPackage ./rdc { };
+
+      #rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { };
+
+      #aotriton = self.callPackage ./aotriton { stdenv = origStdenv; };
+
+      #hipify = self.callPackage ./hipify {
+      #  stdenv = origStdenv;
+      #};
+
+      ## hsakmt was merged into rocm-runtime
+      #hsakmt = self.rocm-runtime;
+
+      #rocprofiler = self.callPackage ./rocprofiler {
+      #  inherit (llvm) clang;
+      #};
+      #rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
+
+      #rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
+
+      #rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
+
+      #rocgdb = self.callPackage ./rocgdb { };
+
+      #rocdbgapi = self.callPackage ./rocdbgapi { };
+
+      #rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
+
+      #rocprim = self.callPackage ./rocprim { };
+
+      #rocsparse = self.callPackage ./rocsparse { };
+
+      #rocthrust = self.callPackage ./rocthrust { };
+
+      #rocrand = self.callPackage ./rocrand { };
+
+      #hiprand = self.callPackage ./hiprand { };
+
+      #rocfft = self.callPackage ./rocfft { };
+
+      #mscclpp = self.callPackage ./mscclpp { };
+
+      #rccl = self.callPackage ./rccl { };
+
+      #rocshmem = self.callPackage ./rocshmem { };
+
+      #hipcub = self.callPackage ./hipcub { };
+
+      #hipsparse = self.callPackage ./hipsparse { };
+
+      #hipfort = self.callPackage ./hipfort { };
+
+      #hipfft = self.callPackage ./hipfft { };
+
+      #hiprt = self.callPackage ./hiprt { };
+
+      #tensile = pyPackages.callPackage ./tensile {
+      #  inherit (self)
+      #    rocmUpdateScript
+      #    clr
+      #    ;
+      #};
+
+      #rocblas = self.callPackage ./rocblas { };
+
+      #rocsolver = self.callPackage ./rocsolver { };
+
+      #rocwmma = self.callPackage ./rocwmma { };
+
+      #rocalution = self.callPackage ./rocalution { };
+
+      #rocmlir-rock = self.callPackage ./rocmlir {
+      #  buildRockCompiler = true;
+      #};
+      #rocmlir = self.rocmlir-rock;
+
+      #hipsolver = self.callPackage ./hipsolver { };
+
+      #hipblas-common = self.callPackage ./hipblas-common { };
+
+      #hipblas = self.callPackage ./hipblas { };
+
+      #hipblaslt = self.callPackage ./hipblaslt { };
+
+      #hipsparselt = self.callPackage ./hipsparselt { };
+
+      #composable_kernel_base = self.callPackage ./composable_kernel/base.nix { };
+      #composable_kernel = self.callPackage ./composable_kernel { };
+
+      #ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
+      #  inherit (self) composable_kernel rocm-toolchain;
+      #};
+
+      #half = self.callPackage ./half { };
+
+      #miopen = self.callPackage ./miopen {
+      #  boost = boost179.override { enableStatic = true; };
+      #};
+
+      #miopen-hip = self.miopen;
+
+      #migraphx = self.callPackage ./migraphx { stdenv = origStdenv; };
+
+      #rpp = self.callPackage ./rpp { };
+
+      #rpp-hip = self.rpp.override { useCPU = false; };
+
+      #rpp-cpu = self.rpp.override { useCPU = true; };
+
+      #mivisionx = self.callPackage ./mivisionx {
+      #  stdenv = origStdenv;
+      #  opencv = opencv.override { enablePython = true; };
+      #};
+
+      #mivisionx-hip = self.mivisionx.override {
+      #  rpp = self.rpp-hip;
+      #  useOpenCL = false;
+      #  useCPU = false;
+      #};
+
+      #mivisionx-cpu = self.mivisionx.override {
+      #  rpp = self.rpp-cpu;
+      #  useOpenCL = false;
+      #  useCPU = true;
+      #};
+
+      ## Even if config.rocmSupport is false we need rocmSupport true
+      ## version of ucc/ucx in openmpi in this package set
+      #openmpi = openmpi-orig.override (
+      #  prev:
+      #  let
+      #    ucx = prev.ucx.override {
+      #      enableCuda = false;
+      #      enableRocm = true;
+      #      rocmPackages = self;
+      #    };
+      #  in
+      #  {
+      #    inherit ucx;
+      #    ucc = prev.ucc.override {
+      #      enableCuda = false;
+      #      inherit ucx;
+      #    };
+      #  }
+      #);
+      #mpi = self.openmpi;
+
+      meta = {
+        # eval all pkgsRocm release attrs with
+        # nix-eval-jobs --force-recurse pkgs/top-level/release.nix -I . --select "p: p.pkgsRocm" --no-instantiate
+        release-packagePlatforms =
+          let
+            platforms = [
+              "x86_64-linux"
+            ];
+            attrPaths = (builtins.fromJSON (builtins.readFile ./release-attrPaths.json)).attrPaths;
+          in
+          lib.foldl' (
+            acc: path:
+            if lib.hasAttrByPath (lib.splitString "." path) pkgs then
+              lib.recursiveUpdate acc (lib.setAttrByPath (lib.splitString "." path) platforms)
+            else
+              acc
+          ) { } attrPaths;
+      };
+
+      #rocm-bandwidth-test = self.callPackage ./rocm-bandwidth-test {
+      #  rocmPackages = self;
+      #};
+
+      #rocm-tests = self.callPackage ./rocm-tests {
+      #  rocmPackages = self;
+      #};
+    }
+    ## legacy aliases ##
+    // lib.optionalAttrs config.allowAliases {
+      rpp-opencl = throw ''
+        'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
+        Use 'rpp' or 'rpp-cpu' instead.
+      ''; # Added 2026-03-08
+
+      rocmPath = throw ''
+        'rocm-path' has been removed. If a ROCM_PATH value is required in nixpkgs please
+        construct one with the minimal set of required deps.
+        For convenience use outside of nixpkgs consider one of the entries in
+        'rocmPackages.meta'.
+      ''; # Added 2025-09-30
+
+      rocm-merged-llvm = throw ''
+        'rocm-merged-llvm' has been removed.
+        For 'libllvm' or 'libclang' use 'rocmPackages.llvm.libllvm/clang'.
+        For a ROCm compiler toolchain use 'rocmPackages.rocm-toolchain'.
+        If a package uses '$<TARGET_FILE:clang>' in CMake from 'libclang'
+        it may be necessary to convince it to use 'rocm-toolchain' instead.
+        'rocm-merged-llvm' avoided this at the cost of significantly bloating closure
+        size.
+      ''; # Added 2025-09-30
+
+      hsa-amd-aqlprofile-bin = lib.warn ''
+        'hsa-amd-aqlprofile-bin' has been replaced by 'aqlprofile'.
+      '' self.aqlprofile; # Added 2025-08-27
+
+      triton = throw ''
+        'rocmPackages.triton' has been removed. Please use python3Packages.triton
+      ''; # Added 2025-08-24
+
+      rocm-thunk = throw ''
+        'rocm-thunk' has been removed. It's now part of the ROCm runtime.
+      ''; # Added 2025-3-16
+
+      clang-ocl = throw ''
+        'clang-ocl' has been deprecated upstream. Use ROCm's clang directly.
+      ''; # Added 2025-3-16
+
+      miopengemm = throw ''
+        'miopengemm' has been deprecated.
+      ''; # Added 2024-3-3
+
+      miopen-opencl = throw ''
+        'miopen-opencl' has been deprecated.
+      ''; # Added 2024-3-3
+
+      mivisionx-opencl = throw ''
+        'mivisionx-opencl' has been deprecated.
+        Other versions of mivisionx are still available.
+      ''; # Added 2024-3-24
+    }
+  );
+  #scopeForArches =
+  #  arches:
+  #  outer.overrideScope (
+  #    _final: prev: {
+  #      clr = prev.clr.override {
+  #        localGpuTargets = arches;
+  #      };
+  #    }
+  #  );
+in
+outer
 #// lib.genAttrs outer.clr.gpuTargets (arch: scopeForArches [ arch ])
 #// {
+#  # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950
+#  # https://github.com/ROCm/rocm-docs/blob/docs/10.0.0/docs/data/gpus.yaml
 #  gfx9 = scopeForArches [
-#    "gfx906"
 #    "gfx908"
 #    "gfx90a"
 #    "gfx942"
+#    "gfx950"
 #  ];
 #  gfx10 = scopeForArches [
-#    "gfx1010"
 #    "gfx1030"
 #  ];
 #  gfx11 = scopeForArches [
 #    "gfx1100"
 #    "gfx1101"
 #    "gfx1102"
+#    "gfx1103"
 #    "gfx1150"
 #    "gfx1151"
+#    "gfx1152"
+#    "gfx1153"
 #  ];
 #  gfx12 = scopeForArches [
 #    "gfx1200"
 #    "gfx1201"
 #  ];
 #}
+
diff --git a/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff b/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff
index 3a3a712c8bba..9767fc00dfcb 100644
--- a/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff
+++ b/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff
@@ -1,8 +1,8 @@
 diff --git a/clang/lib/Driver/Compilation.cpp b/clang/lib/Driver/Compilation.cpp
-index 06f5e7e7e335..8407d664886a 100644
+index f8ca2a3d0940..a41b008c036d 100644
 --- a/lib/Driver/Compilation.cpp
 +++ b/lib/Driver/Compilation.cpp
-@@ -340,6 +340,9 @@ private:
+@@ -235,6 +235,9 @@ static bool ActionFailed(const Action *A,
  void Compilation::ExecuteJobs(const JobList &Jobs,
                                FailingCommandList &FailingCommands,
                                bool LogOnly) const {
@@ -12,29 +12,28 @@ index 06f5e7e7e335..8407d664886a 100644
    // According to UNIX standard, driver need to continue compiling all the
    // inputs on the command line even one of them failed.
    // In all but CLMode, execute all the jobs unless the necessary inputs for the
-@@ -364,11 +367,25 @@ void Compilation::ExecuteJobs(const JobList &Jobs,
- 
-     JS.setJobState(Next, JobScheduler::JS_RUN);
-     auto Work = [&, Next]() {
-+      auto job_start_time = std::chrono::steady_clock::now();
-       const Command *FailingCommand = nullptr;
-       if (int Res = ExecuteCommand(*Next, FailingCommand, LogOnly)) {
-         FailingCommands.push_back(std::make_pair(Res, FailingCommand));
-         JS.setJobState(Next, JobScheduler::JS_FAIL);
-       } else {
-+        if (logJobs && Next) {
-+          auto now = std::chrono::steady_clock::now();
-+          auto job_duration = std::chrono::duration_cast<std::chrono::seconds>(now - job_start_time).count();
-+          auto duration = std::chrono::duration_cast<std::chrono::seconds>(now - start_time).count();
-+          if (duration > 10 && job_duration > 0) {
-+            if (Next->getOutputFilenames().empty())
-+              if (Next->getExecutable()) llvm::errs() << "Job completed: " << Next->getExecutable() << "\n";
-+              else (llvm::errs() << "Job completed: "), Next->Print(llvm::errs(), "\n", true);
-+            else
-+              llvm::errs() << "Job completed: " << Next->getOutputFilenames().front().c_str() << "\n";
-+          }
-+        }
-+
-         JS.setJobState(Next, JobScheduler::JS_DONE);
-       }
-     };
+@@ -242,12 +245,24 @@ void Compilation::ExecuteJobs(const JobList &Jobs,
+   for (const auto &Job : Jobs) {
+     if (ActionFailed(&Job.getSource(), FailingCommands))
+       continue;
++    auto job_start_time = std::chrono::steady_clock::now();
+     const Command *FailingCommand = nullptr;
+     if (int Res = ExecuteCommand(Job, FailingCommand, LogOnly)) {
+       FailingCommands.push_back(std::make_pair(Res, FailingCommand));
+       // Bail as soon as one command fails in cl driver mode.
+       if (TheDriver.IsCLMode())
+         return;
++    } else if (logJobs) {
++      auto now = std::chrono::steady_clock::now();
++      auto job_duration = std::chrono::duration_cast<std::chrono::seconds>(now - job_start_time).count();
++      auto duration = std::chrono::duration_cast<std::chrono::seconds>(now - start_time).count();
++      if (duration > 10 && job_duration > 0) {
++        if (Job.getOutputFilenames().empty())
++          if (Job.getExecutable()) llvm::errs() << "Job completed: " << Job.getExecutable() << "\n";
++          else (llvm::errs() << "Job completed: "), Job.Print(llvm::errs(), "\n", true);
++        else
++          llvm::errs() << "Job completed: " << Job.getOutputFilenames().front().c_str() << "\n";
++      }
+     }
+   }
+ }
diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
index 4fbb9fb0d1c9..82246842dd3b 100644
--- a/pkgs/development/rocm-modules/10/llvm/default.nix
+++ b/pkgs/development/rocm-modules/10/llvm/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   # LLVM version closest to ROCm fork to override
-  llvmPackages_22,
+  llvmPackages_23,
   overrideCC,
   lndir,
   rocm-device-libs,
@@ -16,7 +16,6 @@
   libffi,
   libxml2,
   removeReferencesTo,
-  fetchpatch,
   # Build compilers and stdenv suitable for profiling
   # leaving compressed line tables (-g1 -gz) unstripped
   # TODO: Should also apply to downstream packages which use rocmClangStdenv?
@@ -36,12 +35,12 @@
 }:
 
 let
-  version = "7.2.4";
+  version = "10.0";
   # major version of this should be the clang version ROCm forked from
-  rocmLlvmVersion = "22.0.0-rocm";
+  rocmLlvmVersion = "23.0.0-rocm";
   # llvmPackages_base version should match rocmLlvmVersion
   # so libllvm's bitcode is compatible with the built toolchain
-  llvmPackages_base = llvmPackages_22;
+  llvmPackages_base = llvmPackages_23;
   llvmPackagesNoBintools = llvmPackages_base.override {
     bootBintools = null;
     bootBintoolsNoLibc = null;
@@ -117,8 +116,8 @@ let
   llvmSrc = fetchFromGitHub {
     owner = "ROCm";
     repo = "llvm-project";
-    tag = "rocm-${version}";
-    hash = "sha256-TwFvQimbax2E37ZC/52lNkHXCgyBNfSGDBaqmas2x/s=";
+    tag = "therock-${version}";
+    hash = "sha256-s2nBt1Hhc03vtosrUaTr+OBCTWsCfZk5GDmziYlCE54=";
   };
   llvmMajorVersion = lib.versions.major rocmLlvmVersion;
   # An llvmPackages (pkgs/development/compilers/llvm/) built from ROCm LLVM's source tree
@@ -253,13 +252,13 @@ let
     # error: '__COUNTER__' is a C2y extension [-Werror,-Wc2y-extensions]
     (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
     # LLVM tries to call git to embed VCS info if FORCE_VC_ aren't set
-    (lib.cmakeFeature "LLVM_FORCE_VC_REVISION" "rocm-${version}")
+    (lib.cmakeFeature "LLVM_FORCE_VC_REVISION" "therock-${version}")
     (lib.cmakeFeature "LLVM_FORCE_VC_REPOSITORY" "https://github.com/ROCm/llvm-project")
     (lib.cmakeFeature "LLVM_VERSION_SUFFIX" "")
     (lib.cmakeBool "LLVM_ENABLE_LIBCXX" withLibcxx)
     (lib.cmakeFeature "CLANG_DEFAULT_CXX_STDLIB" (if withLibcxx then "libc++" else "libstdc++"))
     (lib.cmakeFeature "CLANG_VENDOR" "nixpkgs-AMD")
-    (lib.cmakeFeature "CLANG_REPOSITORY_STRING" "https://github.com/ROCm/llvm-project/tree/rocm-${version}")
+    (lib.cmakeFeature "CLANG_REPOSITORY_STRING" "https://github.com/ROCm/llvm-project/tree/therock-${version}")
   ]
   ++ lib.optionals withLibcxx [
     (lib.cmakeFeature "CLANG_DEFAULT_RTLIB" "compiler-rt")
@@ -293,82 +292,10 @@ let
 in
 overrideLlvmPackagesRocm (s: {
   libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {
-    patches = [
-      # Backport select ptr combine fixes so our LLVM 22 sdag fix backport can apply
-      (fetchpatch {
-        name = "amdgpu-add-baseline-load-select-ptr-combine-test.patch";
-        url = "https://github.com/llvm/llvm-project/commit/ac27b2455ad7c89cc1f928de7beb05933a035031.patch";
-        relative = "llvm";
-        hash = "sha256-1mine1h/oqnn2tKDYW4FntyZXu/foyifrKGkqKOHrPg=";
-      })
-      (fetchpatch {
-        name = "amdgpu-fix-treating-divergent-loads-as-uniform.patch";
-        url = "https://github.com/llvm/llvm-project/commit/d3c3c6bab5df051d9db12ea96add2211df9d81be.patch";
-        relative = "llvm";
-        hash = "sha256-9VB77d4d+nwX8s+JBq1PXmbmqT7oD6lRC0uDIrTgjjo=";
-      })
-      (fetchpatch {
-        name = "dag-allow-select-ptr-combine-for-non-0-address-spaces.patch";
-        url = "https://github.com/llvm/llvm-project/commit/0e1cb2de90aafa1d5dbd46fc9e6c4e743700fa8b.patch";
-        relative = "llvm";
-        hash = "sha256-6Pj3pRESaho60YhXWwaQxEKteSuziZseeT4FbZqZANk=";
-      })
-    ]
-    # https://github.com/NixOS/nixpkgs/pull/564039 introduces minimal-arm64e_x1-support.patch that depends on llvm 22.1.0
-    # Patches to clang, compiler-rt-libc, and these patches bridge the gap between llvm 22.0.0 and ~22.1.8
-    # arm64e_x1: Can be removed when upgrading to rocm 10
-    ++ [
-      (fetchpatch {
-        name = "wasm-add-wasm32-linux-muslwali-target.patch";
-        url = "https://github.com/llvm/llvm-project/commit/7e7c923b5890e62f4b5920c2f8a2e51f586a186c.patch";
-        relative = "llvm";
-        hash = "sha256-KbM7M4osxaaxkn5UN+csNm+aKvaWgJ0KQnKHHpI+Qxo=";
-      })
-      (fetchpatch {
-        name = "adt-allow-arbitrary-number-of-cases-in-stringswitch.patch";
-        url = "https://github.com/llvm/llvm-project/commit/8642762ac356f0b8432b78d7a32c1f5213e494b3.patch";
-        relative = "llvm";
-        hash = "sha256-aQBmMSJ+aunE7HLpfIizBH7Be1kmcN6nxUk2sV9d3Qo=";
-      })
-      (fetchpatch {
-        name = "adt-migrate-stringswitch-cases-to-new-overload.patch";
-        url = "https://github.com/llvm/llvm-project/commit/2ed7baafc3bf5b4321e3f77dfb1ce291e62bcadc.patch";
-        relative = "llvm";
-        hash = "sha256-cV9POhuJFCnjCdPL6Lym2cmKLeW/2k34N2rwauxU7MA=";
-      })
-      (fetchpatch {
-        name = "lfi-introduce-aarch64-lfi-target.patch";
-        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
-        relative = "llvm";
-        hash = "sha256-yxvmZg3BTlIrNeer90cYnF7yuRyraeVg1nbiaRVr+zc=";
-      })
-    ]
+    patches = [ ]
     ++ old.patches
     ++ [
       ./perf-increase-namestring-size.patch
-      # v64i8 shuffle lowering inf loop on VBMI targets, hangs whisper-cpp etc
-      # https://github.com/NixOS/nixpkgs/issues/497745
-      (fetchpatch {
-        # https://github.com/llvm/llvm-project/pull/182832
-        name = "llvm-x86-v64i8-add-test-coverage.patch";
-        url = "https://github.com/llvm/llvm-project/commit/0e3a96d0ec01e3575674d72c4e23bf98affdca28.patch";
-        relative = "llvm";
-        hash = "sha256-qhRkB8Fjz/fNacuGv1OFkiTNOQ0/QQ9p4pLFudwrTzM=";
-      })
-      (fetchpatch {
-        # https://github.com/llvm/llvm-project/pull/182852
-        name = "llvm-x86-v64i8-prefer-vpermv3-on-vbmi.patch";
-        url = "https://github.com/llvm/llvm-project/commit/8f5880d3ae4e5dfc748985d90e5413671028aa3e.patch";
-        relative = "llvm";
-        hash = "sha256-4DU6gu/1+iQpzvVYBlTTUKtw77QSRyTja4hdel4D5Cw=";
-      })
-      (fetchpatch {
-        # https://github.com/llvm/llvm-project/pull/183109
-        name = "llvm-x86-v64i8-skip-repeated-mask-lane-permute-on-vbmi.patch";
-        url = "https://github.com/llvm/llvm-project/commit/1b9fea021840f17c41ea980300d0fc45e7285909.patch";
-        relative = "llvm";
-        hash = "sha256-9Akm78QQr8BIMrVWwDG3poWS1HuQ0hpIQWfke3oADgg=";
-      })
       # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
       # it was reverted as it's a pessimization for non-GPU archs, but this compiler
       # is used mostly for amdgpu
@@ -423,41 +350,14 @@ overrideLlvmPackagesRocm (s: {
   clang-unwrapped = (
     (s.prev.clang-unwrapped.override {
       enableClangToolsExtra = false;
+      # allow test to pickup this packages overrides
+      libclang = s.final.clang-unwrapped;
     }).overrideAttrs
       (old: {
         passthru = old.passthru // {
           inherit gcc-prefix;
         };
-        patches = [
-          (fetchpatch {
-            # [clang][cmake] Add option to control scan-build-py installation (#172727)
-            name = "clang-scan-build-py-configurable.patch";
-            url = "https://github.com/llvm/llvm-project/commit/f5759eeb63a3a5ce7d555c13c3126cea84e0c7b1.patch";
-            relative = "clang";
-            hash = "sha256-73IDPGZWKX4vny3x5FJ3/NQw8XRad9UNwfYkvQdMB4s=";
-          })
-        ]
-        # arm64e_x1: Can be removed when upgrading to rocm 10
-        ++ [
-          (fetchpatch {
-            name = "wasm-add-wasm32-linux-muslwali-target.patch";
-            url = "https://github.com/llvm/llvm-project/commit/7e7c923b5890e62f4b5920c2f8a2e51f586a186c.patch";
-            relative = "clang";
-            hash = "sha256-QGqil4rs9wFFa8J25ghWKTE8YG2+AbGG81dt5ReAw9k=";
-          })
-          (fetchpatch {
-            name = "adt-migrate-stringswitch-cases-to-new-overload.patch";
-            url = "https://github.com/llvm/llvm-project/commit/2ed7baafc3bf5b4321e3f77dfb1ce291e62bcadc.patch";
-            relative = "clang";
-            hash = "sha256-w9sS+pwawHqxGkTAWMinzF1r9ZyWMTmI119X/NdQoc8=";
-          })
-          (fetchpatch {
-            name = "lfi-introduce-aarch64-lfi-target.patch";
-            url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
-            relative = "clang";
-            hash = "sha256-CcwqLvhDAJSr3dkRDqJKe3pVD2G+w5JMgtGkUx6pUPc=";
-          })
-        ]
+        patches = [ ]
         ++ old.patches
         ++ [
           # Never add FHS include paths
@@ -467,12 +367,6 @@ overrideLlvmPackagesRocm (s: {
           ./clang-log-jobs.diff
           ./opt-offload-compress-on-by-default.patch
           ./perf-shorten-gcclib-include-paths.patch
-          (fetchpatch {
-            # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
-            hash = "sha256-OsarDZXuJ5vAXTP4i0NBUeK/r6tQPumaqmMWkf29UtM=";
-            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch";
-            relative = "clang";
-          })
         ];
         # ROCm 7.2 commits 4dda51261a6 "Replace hostexec with upstream rpc"
         # and 2ca1509d6d2 "Put the RTL, Back!", added CGEmitEmissaryExec.cpp which
@@ -559,15 +453,7 @@ overrideLlvmPackagesRocm (s: {
       isGNU = false;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
-    patches = [
-      # arm64e_x1: Can be removed when upgrading to rocm 10
-      (fetchpatch {
-        name = "lfi-introduce-aarch64-lfi-target.patch";
-        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
-        relative = "compiler-rt";
-        hash = "sha256-xgvVXG+IGa9qwv60ioER6N5nC7XPRPEDHVUrQ5n9RBI=";
-      })
-    ]
+    patches = [ ]
     ++ old.patches;
     meta = old.meta // llvmMeta;
   });
@@ -596,6 +482,8 @@ overrideLlvmPackagesRocm (s: {
             # OMPD support is broken in ROCm 6.3+ Haven't investigated why.
             "-DLIBOMP_OMPD_SUPPORT:BOOL=FALSE"
             "-DLIBOMP_OMPD_GDB_SUPPORT:BOOL=FALSE"
+            # attempts to duplicates files from /lib and $dev to $src/openmp/exports when $src is readonly
+            "-DLIBOMP_COPY_EXPORTS=false"
           ];
         buildInputs = old.buildInputs ++ [
           clang-unwrapped
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
index e7663a1f7130..5b8e5b8155a3 100644
--- a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
@@ -34,15 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
       relative = "amd/comgr";
     })
-    # [Comgr] Extend ISA compatibility for CCOB
-    (fetchpatch {
-      hash = "sha256-/50I+PqxL3oaQMqg5vR7+ibUcXO1SvfXBdw/sybRt1o=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch";
-      relative = "amd/comgr";
-    })
-    # Fix: CCOB compat patch used coerced (featureless) name for output filename,
-    # causing CLR's code_obj_map key to miss when looking up device ISA with features
-    ./fix-ccob-compat-output-filename.patch
   ];
 
   postPatch =
@@ -55,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     + ''
       substituteInPlace src/comgr-env.cpp \
         --replace-fail \
-          'return EnvLLVMPath;' \
+          'return EnvLLVMPath ? EnvLLVMPath : "";' \
           'return EnvLLVMPath ? EnvLLVMPath : "${llvm.rocm-toolchain}";'
     '';
 
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch b/pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch
deleted file mode 100644
index 813f419ef3a9..000000000000
--- a/pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/comgr-compiler.cpp
-+++ b/src/comgr-compiler.cpp
-@@ -1425,7 +1425,7 @@
-       // Add an output file for each target
-       SmallString<128> OutputFilePath = OutputDir;
-       sys::path::append(OutputFilePath,
--                        OutputPrefix + "-" + CompatEntry + "." + FileExtension);
-+                        OutputPrefix + "-" + Entry + "." + FileExtension);
-
-       BundlerConfig.TargetNames.emplace_back(CompatEntry);
-       BundlerConfig.OutputFileNames.emplace_back(OutputFilePath);
diff --git a/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch b/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch
index 500ff37a9905..e5a990b875ac 100644
--- a/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch
+++ b/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch
@@ -1,8 +1,6 @@
-diff --git a/cmake/Packages.cmake b/cmake/Packages.cmake
-index 07c60eb..c736b3e 100644
---- a/cmake/Packages.cmake
-+++ b/cmake/Packages.cmake
-@@ -12,24 +12,29 @@ set_target_properties(${target} PROPERTIES
+--- a/cmake/Packages.cmake	2026-09-20 19:45:16.236395164 -0700
++++ b/cmake/Packages.cmake	2026-09-20 19:45:16.252171984 -0700
+@@ -12,21 +12,26 @@
    IMPORTED_LOCATION \"${target_path}\")")
  endforeach()
  configure_file(AMDDeviceLibsConfig.cmake.in
@@ -10,9 +8,6 @@ index 07c60eb..c736b3e 100644
 +  lib/cmake/AMDDeviceLibs/AMDDeviceLibsConfig.cmake
    @ONLY)
  
- 
- set(install_path_suffix "amdgcn/bitcode")
- 
  # Generate the install-tree package.
 -# We do not know the absolute path to the intall tree until we are installed,
 -# so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
diff --git a/pkgs/development/rocm-modules/10/update.nix b/pkgs/development/rocm-modules/10/update.nix
index 7ffc5f9a7e6c..77d04f185ed6 100644
--- a/pkgs/development/rocm-modules/10/update.nix
+++ b/pkgs/development/rocm-modules/10/update.nix
@@ -9,16 +9,57 @@
   owner ? finalAttrs.src.owner,
   repo ? finalAttrs.src.repo,
   page ? "releases?per_page=10",
-  # input: array of [ { tag_name: "rocm-6.x.x", }, ... ]. some entries may have bad names like rocm-test-date we want to skip
-  # output: first tag_name/name that's a proper version if any
-  filter ? "map(.tag_name // .name) | map(select(test(\"^rocm-[0-9]+\\\\.[0-9]+(\\\\.[0-9]+)?$\"))) | first | ltrimstr(\"rocm-\")",
+  tagPrefix ? "rocm|therock",
+  prefixSeparator ? "-",
+  versionPattern ? "[0-9]+\\\\.[0-9]+(\\\\.[0-9]+)?",
+  # Allow a trailing .postN component (e.g. 0.1.29.post1)
+  allowPostRelease ? false,
+  maxMajor ? 10,
+  excludePrereleases ? true,
 }:
 
+# Use the following to build an example when debugging:
+# nix-build --no-out-link -E '
+# let pkgs = import <nixpkgs> { };
+# in (builtins.elemAt ((pkgs.callPackage ./update.nix { })
+#      { name  = "rocminfo";
+#        owner = "ROCm";
+#        repo  = "rocm-systems";
+#    }) 0)'
 let
   pname =
     if lib.hasPrefix "rocm-llvm-" name then "llvm.${lib.removePrefix "rocm-llvm-" name}" else name;
 
-  updateScript = writeScript "update.sh" ''
+  prefixGroup = if tagPrefix == "" then "" else "(${tagPrefix})${prefixSeparator}";
+  postPattern = if allowPostRelease then "(\\\\.post[0-9]+)?" else "";
+  tagRegex = "^${prefixGroup}(?<v>${versionPattern}${postPattern})$";
+  packageSuffix = lib.optionalString (maxMajor != null) "_" + (toString maxMajor);
+
+  # input: array of [ { tag_name: "rocm-6.x.x", }, ... ]. some entries may have bad names like rocm-test-date we want to skip
+  # output: first tag_name/name that's a proper version if any
+  filter = lib.concatStringsSep " | " ([
+    "if type == \"array\" then . else [.] end"
+  ]
+  ++ lib.optionals excludePrereleases [
+    ". as $all"
+    "($all | map(select(.prerelease != true))) as $stable"
+    "if ($stable | length) > 0 then $stable else $all end"
+  ]
+  ++ [
+    "map(.tag_name // .name)"
+    "map(select(test(\"${tagRegex}\")))"
+    "map(capture(\"${tagRegex}\").v)"
+  ]
+  ++ lib.optionals (maxMajor != null) [
+    "map(select((split(\".\")[0] | tonumber) <= ${toString maxMajor}))"
+  ]
+  ++ [
+    # Non-numeric components (e.g. post1, b) sort after the numeric ones of the same base version
+    "sort_by(split(\".\") | map(if test(\"^[0-9]+$\") then tonumber else 999999 end))"
+    "last // empty"
+  ]);
+
+  updateScript = writeScript "update.sh" (''
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p curl jq common-updater-scripts
     set -euo pipefail
@@ -34,10 +75,9 @@ let
 
     find_valid_version() {
       local releases="$1"
-      >&2 echo "$releases"
-      # Wrap in array if not already an array to make handling specific release or tags page the same
-      >&2 echo jq -r 'if type == "array" then . else [.] end | ${filter}'
-      echo "$releases" | jq -r 'if type == "array" then . else [.] end | ${filter}'
+      echo "$releases" | jq -cM >&2
+      >&2 echo 'jq -r ${filter}'
+      echo "$releases" | jq -r '${filter}'
     }
 
     releases="$(fetch_releases)"
@@ -50,14 +90,17 @@ let
 
     IFS='.' read -ra version_arr <<< "$version"
 
-    >&2 echo parsed version "$version_arr" from "$version"
-
-    if (( ''${version_arr[0]} > 7 )); then
-      echo "'rocmPackages.${pname}' is already at its maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_X.${pname}'." >&2
+    >&2 echo parsed version "''${version_arr[0]}" from "$version"
+  ''
+  + lib.optionalString (maxMajor != null) ''
+    >&2 echo "''${version_arr[0]}"
+    if (( ''${version_arr[0]} > ${toString maxMajor} )); then
+      echo "'rocmPackages.${pname}' is already at its maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_${toString (maxMajor + 1)}.${pname}'." >&2
       exit 1
     fi
-
-    update-source-version rocmPackages.${pname} "$version" --ignore-same-hash
-  '';
+  ''
+  + ''
+    update-source-version rocmPackages${packageSuffix}.${pname} "$version" --ignore-same-hash
+  '');
 in
 [ updateScript ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86bcc4114921..1a1a7cbea242 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1814,6 +1814,7 @@ with pkgs;
 
   rocmPackages = rocmPackages_7;
   rocmPackages_7 = recurseIntoAttrs (callPackage ../development/rocm-modules/7 { });
+  rocmPackages_10 = recurseIntoAttrs (callPackage ../development/rocm-modules/10 { });
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
 
