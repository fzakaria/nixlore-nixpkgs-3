From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.triton: fix gpu tests
Date: Thu, 05 Nov 2026 21:31:00 +0000
Message-ID: <583792.patch.03ecdf9bd0c0@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/03ecdf9bd0c0a622b52dc3d9bb6542f64fbce043
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triton/default.nix         | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 70b22145bebd..cc5833100f20 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -285,7 +285,23 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
       doCheck = true;
 
+      # Use the host driver and NVIDIA tools from Nixpkgs. The compiler wrapper
+      # must allow the non-store driver path for runtime JIT builds.
+      env = {
+        NIX_ENFORCE_PURITY = "0";
+        # cuobjdump looks up nvdisasm independently of Triton's knobs.
+        NVDISASM_PATH = "${cudaPackages.cuda_nvdisasm}/bin";
+        TRITON_CUOBJDUMP_PATH = lib.getExe' cudaPackages.cuda_cuobjdump "cuobjdump";
+        TRITON_LIBCUDA_PATH = "${addDriverRunpath.driverLink}/lib";
+        TRITON_NVDISASM_PATH = lib.getExe' cudaPackages.cuda_nvdisasm "nvdisasm";
+        TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas";
+      };
+
       disabledTests = [
+        # Nixpkgs builds AMD codegen as a standalone library, so the default path
+        # intentionally differs from the in-tree location asserted by this test.
+        "test_amd_codegen_path_override"
+
         # triton.runtime.errors.OutOfResources: out of resource: shared memory,
         # Required: 131072, Hardware limit: 101376. Reducing block sizes or `num_stages` may help.
         "test_gather"
@@ -343,8 +359,16 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         # Triton Error [CUDA]: \n
         "python/test/unit/tools/test_aot.py"
 
-        # ptxas fatal   : Unknown option 'sass'
-        "python/test/unit/tools/test_disasm.py"
+        # ValueError: 'sm89' is not a valid TranslatorTarget on Ada.
+        "python/test/unit/tools/test_triton_to_gluon.py::test_atomic_add"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_cat"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_cat_translation"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_extrema_reduction"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_num_threads"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_reduce_to_scalar"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_simple_kernel"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_split"
+        "python/test/unit/tools/test_triton_to_gluon.py::test_triton_reshape_trans"
 
         # assert 'mma.sync.aligned.m16n8k16.row.col.f32.f16.f16.f32' in ptx
         # AssertionError: assert 'mma.sync.aligned.m16n8k16.row.col.f32.f16.f16.f32' in ...
@@ -363,6 +387,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         "python/test/unit"
       ];
 
+      # Avoid running pytest again from the hook's preDistPhases.
+      dontUsePytestCheck = true;
       checkPhase = "pytestCheckPhase";
 
       installPhase = "touch $out";
