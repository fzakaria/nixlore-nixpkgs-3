From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton: fix gpu tests
Date: Tue, 29 Dec 2026 16:18:09 +0000
Message-ID: <608995.patch.deafc60b8086@nixpkgs.nixlore.dev>
In-Reply-To: <608995@nixpkgs.nixlore.dev>
References: <608995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608995/commits/deafc60b80864224651b2c5bf3b86b0097ca318f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triton/default.nix         | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 70b22145bebd..0e82810334d7 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -285,7 +285,19 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
       doCheck = true;
 
+      # Use the host driver and NVIDIA tools from Nixpkgs.
+      env = {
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
@@ -343,8 +355,16 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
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
