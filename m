From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton: fix CUDA tool lookup and SM 8.9 GPU checks
Date: Mon, 28 Dec 2026 16:31:07 +0000
Message-ID: <608562.patch.e5ed9acf5f62@nixpkgs.nixlore.dev>
In-Reply-To: <608562@nixpkgs.nixlore.dev>
References: <608562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608562/commits/e5ed9acf5f626dfeed815fe31dad069c745cebc7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../0004-nvidia-allow-static-ptxas-path.patch | 13 ----
 .../python-modules/triton/default.nix         | 77 ++++++++-----------
 .../triton/sm89-translator.patch              | 20 +++++
 3 files changed, 53 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
 create mode 100644 pkgs/development/python-modules/triton/sm89-translator.patch

diff --git a/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch b/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
deleted file mode 100644
index 17f13dae2139..000000000000
--- a/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/python/triton/knobs.py b/python/triton/knobs.py
-index 161f739bd..047b19d69 100644
---- a/python/triton/knobs.py
-+++ b/python/triton/knobs.py
-@@ -208,6 +208,8 @@ class env_nvidia_tool(env_base[str, NvidiaTool]):
-         else:
-             paths = [self.default_path]
- 
-+        import shlex
-+        paths.extend(shlex.split("@nixpkgsExtraBinaryPaths@"))
-         for path in paths:
-             if tool := NvidiaTool.from_path(path):
-                 return tool
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index cc5833100f20..df865cb910c1 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -20,6 +20,7 @@
   ninja,
   lit,
   llvm,
+  makeBinaryWrapper,
   writableTmpDirAsHomeHook,
 
   # buildInputs
@@ -46,6 +47,11 @@
 
 let
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  libCudaDir =
+    if (cudaPackages.cuda_compat.meta.available or false) then
+      "${cudaPackages.cuda_compat}/compat"
+    else
+      "${addDriverRunpath.driverLink}/lib";
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "triton";
@@ -73,12 +79,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     ./inject-nix-cmakeFlags.patch
   ]
   ++ lib.optionals cudaSupport [
+    ./sm89-translator.patch
     (replaceVars ./0003-nvidia-cudart-a-systempath.patch {
       cudaToolkitIncludeDirs = "${lib.getInclude cudaPackages.cuda_cudart}/include";
     })
-    (replaceVars ./0004-nvidia-allow-static-ptxas-path.patch {
-      nixpkgsExtraBinaryPaths = lib.escapeShellArgs [ (lib.getExe' cudaPackages.cuda_nvcc "ptxas") ];
-    })
   ];
 
   postPatch =
@@ -135,7 +139,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
     # AMDGPU code generation is dlopened from a standalone library, built separately.
     # It can still be overridden at runtime with `TRITON_AMD_CODEGEN_PATH`.
-    + ''
+    + lib.optionalString (!cudaSupport) ''
       substituteInPlace third_party/amd/backend/compiler.py \
         --replace-fail \
           'return str(Path(__file__).parent / "lib" / library)' \
@@ -144,6 +148,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
     # triton will try dlopening libcublas.so at runtime
     + lib.optionalString cudaSupport ''
+      substituteInPlace third_party/nvidia/backend/driver.py \
+        --replace-fail \
+          'candidates = ["libcuda.so.1"]' \
+          'candidates = ["libcuda.so.1", os.path.join(knobs.nvidia.libcuda_path or "${libCudaDir}", "libcuda.so.1")]'
       substituteInPlace third_party/nvidia/include/cublas_instance.h \
         --replace-fail \
           '"libcublas.so"' \
@@ -168,7 +176,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
     # Upstream's setup.py tries to write cache somewhere in ~/
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.optional cudaSupport makeBinaryWrapper;
 
   cmakeFlags = [
     (lib.cmakeFeature "LLVM_SYSPATH" "${llvm}")
@@ -206,12 +215,22 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   # fails the fixup phase.
   postInstall = ''
     rm -rf "$out/${python.sitePackages}/triton/plugins"
+  ''
+  + lib.optionalString cudaSupport ''
+    backends="$out/${python.sitePackages}/triton/backends"
+    ln -s "${finalAttrs.env.TRITON_AMD_CODEGEN_PATH}" "$backends/amd/lib/libtriton_amd_codegen.so"
+    mkdir -p "$backends/nvidia/bin"
+    ln -s "${finalAttrs.env.TRITON_PTXAS_PATH}" "$backends/nvidia/bin/ptxas"
+    ln -s "${finalAttrs.env.TRITON_PTXAS_PATH}" "$backends/nvidia/bin/ptxas-blackwell"
+    makeBinaryWrapper "${finalAttrs.env.TRITON_CUOBJDUMP_PATH}" "$backends/nvidia/bin/cuobjdump" \
+      --set-default NVDISASM_PATH "${builtins.dirOf finalAttrs.env.TRITON_NVDISASM_PATH}"
+    ln -s "${finalAttrs.env.TRITON_NVDISASM_PATH}" "$backends/nvidia/bin/nvdisasm"
   '';
 
   env = {
     TRITON_BUILD_PROTON = "OFF";
     TRITON_OFFLINE_BUILD = true;
-    # Skip fetching the prebuilt AMDGPU codegen library, see `postPatch`
+    # Skip fetching the prebuilt AMDGPU codegen library
     TRITON_AMD_CODEGEN_PATH = "${finalAttrs.passthru.amd-codegen}/lib/libtriton_amd_codegen.so";
   }
   // lib.optionalAttrs cudaSupport {
@@ -221,7 +240,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
       "-Wno-stringop-overread"
     ];
 
-    # TODO: Unused because of how TRITON_OFFLINE_BUILD currently works (subject to change)
     TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
     TRITON_CUOBJDUMP_PATH = lib.getExe' cudaPackages.cuda_cuobjdump "cuobjdump";
     TRITON_NVDISASM_PATH = lib.getExe' cudaPackages.cuda_nvdisasm "nvdisasm";
@@ -285,23 +303,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
       doCheck = true;
 
-      # Use the host driver and NVIDIA tools from Nixpkgs. The compiler wrapper
-      # must allow the non-store driver path for runtime JIT builds.
-      env = {
-        NIX_ENFORCE_PURITY = "0";
-        # cuobjdump looks up nvdisasm independently of Triton's knobs.
-        NVDISASM_PATH = "${cudaPackages.cuda_nvdisasm}/bin";
-        TRITON_CUOBJDUMP_PATH = lib.getExe' cudaPackages.cuda_cuobjdump "cuobjdump";
-        TRITON_LIBCUDA_PATH = "${addDriverRunpath.driverLink}/lib";
-        TRITON_NVDISASM_PATH = lib.getExe' cudaPackages.cuda_nvdisasm "nvdisasm";
-        TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas";
-      };
-
       disabledTests = [
-        # Nixpkgs builds AMD codegen as a standalone library, so the default path
-        # intentionally differs from the in-tree location asserted by this test.
-        "test_amd_codegen_path_override"
-
         # triton.runtime.errors.OutOfResources: out of resource: shared memory,
         # Required: 131072, Hardware limit: 101376. Reducing block sizes or `num_stages` may help.
         "test_gather"
@@ -315,12 +317,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         # ...
         "test_print"
 
-        # This test ensures that the ptxas binary is available under .../site-packages/triton/backends/nvidia/bin/ptxas
-        # Usually, this is where the install script downloads and copies ptxas to.
-        # However, this is not the case here, as triton is built with TRITON_OFFLINE_BUILD=1
-        # and TRITON_PTXAS_PATH=<path_to_nix_store_ptxas>
-        "test_nvidia_tool"
-
         # Assertion `ctaLayout.getNumOutDims() == rank' failed in
         # TritonGPUAccelerateMatmul on Blackwell (compute capability 12.0).
         "test_batched_mxfp"
@@ -352,24 +348,9 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         # torch.AcceleratorError: CUDA error: device-side assert triggered
         "python/test/unit/test_debug.py"
 
-        # ptxas fatal   : Unexpected non-ASCII character encountered on line 1
-        # ptxas fatal   : Ptx assembly aborted due to errors
-        "python/test/unit/language/test_line_info.py"
-
         # Triton Error [CUDA]: \n
         "python/test/unit/tools/test_aot.py"
 
-        # ValueError: 'sm89' is not a valid TranslatorTarget on Ada.
-        "python/test/unit/tools/test_triton_to_gluon.py::test_atomic_add"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_cat"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_cat_translation"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_extrema_reduction"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_num_threads"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_reduce_to_scalar"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_simple_kernel"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_split"
-        "python/test/unit/tools/test_triton_to_gluon.py::test_triton_reshape_trans"
-
         # assert 'mma.sync.aligned.m16n8k16.row.col.f32.f16.f16.f32' in ptx
         # AssertionError: assert 'mma.sync.aligned.m16n8k16.row.col.f32.f16.f16.f32' in ...
         "python/test/unit/language/test_core.py::test_dot[1-1-2-32-1-False-False-None-ieee-float8e5-float32-1-None]"
@@ -378,6 +359,14 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         "python/test/unit/language/test_core.py::test_scaled_dot[64-128-128-True-False-True-e4m3-fp16-4-16-1]"
       ];
 
+      # https://github.com/triton-lang/triton/pull/11666
+      postPatch = ''
+        substituteInPlace python/test/unit/runtime/test_no_torch_dispatch.py \
+          --replace-fail \
+            'if not is_cuda() and torch.cuda.get_device_capability()[0] >= 9:' \
+            'if not is_cuda() or torch.cuda.get_device_capability()[0] < 9:'
+      '';
+
       # import path conflict
       preCheck = ''
         rm -r python/triton
diff --git a/pkgs/development/python-modules/triton/sm89-translator.patch b/pkgs/development/python-modules/triton/sm89-translator.patch
new file mode 100644
index 000000000000..c878bb68f5c3
--- /dev/null
+++ b/pkgs/development/python-modules/triton/sm89-translator.patch
@@ -0,0 +1,20 @@
+--- a/python/triton/tools/triton_to_gluon_translator/target.py
++++ b/python/triton/tools/triton_to_gluon_translator/target.py
+@@ -14,4 +14,5 @@
+     GENERIC = "generic"
+     SM80 = "sm80"
++    SM89 = "sm89"
+     SM90 = "sm90"
+     SM100 = "sm100"
+@@ -45,4 +46,5 @@
+         return self in (
+             TranslatorTarget.SM80,
++            TranslatorTarget.SM89,
+             TranslatorTarget.SM90,
+             TranslatorTarget.SM100,
+@@ -68,4 +70,4 @@
+             if self in (TranslatorTarget.SM90):
+                 return f"{base}.hopper_helpers"
+-            if self in (TranslatorTarget.SM80):
++            if self in (TranslatorTarget.SM80, TranslatorTarget.SM89):
+                 return f"{base}.nvidia_helpers"
