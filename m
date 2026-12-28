From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] cudaPackages.cutlass: 4.8.1 -> 4.9.0, python3Packages.nvidia-cutlass-operators: 0.3.0 -> 0.4.0
Date: Mon, 28 Dec 2026 03:58:42 +0000
Message-ID: <608339.patch.1c2f4170a356@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/1c2f4170a356798f57e72f07a39d8a08fb713420
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035842.8NIut7RgQLlpwmRv1omz3dSAIFkVRlDYota6cxbWmd4@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/cutlass.nix         |   4 +-
 .../nvidia-cutlass-operators/default.nix      |  27 +-
 .../import-torch-only-where-needed.patch      | 249 +++++-------------
 3 files changed, 98 insertions(+), 182 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index 52d99e99c7eb..484cda08733b 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -46,13 +46,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cutlass";
-  version = "4.8.1";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gc3HqRZGTapmCisThmEQQqbn1NenObxGK/bM0rtKaPg=";
+    hash = "sha256-uDH8JqS30l7iZQp7SlvtIFlFXWCEiYTxCZd8t22cPhk=";
   };
 
   # TODO: As a header-only library, we should make sure we have an `include` directory or similar which is not a
diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
index 7b1b9e827b1e..c5c0f28c9bcb 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  stdenv,
   cudaPackages,
   writeShellApplication,
 
@@ -11,6 +12,7 @@
   apache-tvm-ffi,
   networkx,
   nvidia-cutlass-dsl,
+  pyyaml,
 
   # optional-dependencies
   nvidia-matmul-heuristics,
@@ -52,18 +54,16 @@ buildPythonPackage (finalAttrs: {
   # `__version__` of cutlass.operators, which is versioned independently of CUTLASS. A cudaPackages.cutlass update that
   # changes `__version__` breaks this package (pythonMetadataCheckHook) until passthru.updateScript is run, so run it in
   # the same change.
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   # cudaPackages.cutlass's source, so that Nixpkgs has one CUTLASS
   inherit (cudaPackages.cutlass) src;
 
-  # Both are open upstream PRs, so they are vendored: each is the `git format-patch -1` of its PR's commit. Drop them
-  # once a CUTLASS release includes them.
   patches = [
     # Import torch only where the blockscaled GEMM kernels need it, so `import cutlass.operators` works without the torch
     # extra
-    # https://github.com/NVIDIA/cutlass/pull/3768 (open, a draft), commit 795b006d4afb17228d837a984a3921e3a8b225e6
+    # https://github.com/NVIDIA/cutlass/pull/3768
     ./import-torch-only-where-needed.patch
     # pytest 9 moved running_on_ci from _pytest.assertion.util to _pytest.compat (test/utils, used by passthru.gpuCheck)
     # https://github.com/NVIDIA/cutlass/pull/3744 (open), commit 0da587a179827cec76a44a51e01fa37b5aa526d2
@@ -79,6 +79,7 @@ buildPythonPackage (finalAttrs: {
     apache-tvm-ffi
     networkx
     nvidia-cutlass-dsl
+    pyyaml
   ];
 
   # The jax extra is left out: jax is a large dependency for an alternative frontend.
@@ -100,6 +101,24 @@ buildPythonPackage (finalAttrs: {
   # distribution's `cutlass/` directory to `cutlass.__path__` (`_APPROVED_CUTLASS_SIBLINGS`).
   pythonImportsCheck = [ "cutlass.operators" ];
 
+  # https://github.com/pytorch/pytorch/blob/v2.15.0/aten/src/ATen/native/Copy.cpp#L145-L164
+  preCheck = lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) ''
+    substituteInPlace test/unit/test_blockscaled_efc_operator_metadata.py \
+      --replace-fail 'device="cpu").to(a_dtype)' 'device="cpu", dtype=a_dtype)' \
+      --replace-fail 'device="cpu").to(b_dtype)' 'device="cpu", dtype=b_dtype)'
+    substituteInPlace test/unit/test_efc_operator_metadata.py \
+      --replace-fail 'device="cpu").to(ab_dtype)' 'device="cpu", dtype=ab_dtype)'
+    substituteInPlace test/unit/test_metadata.py \
+      --replace-fail 'scales[scale_name].to(torch.float16)' 'torch.ones_like(scales[scale_name], dtype=torch.float16)'
+    substituteInPlace test/unit/test_profiler.py \
+      --replace-fail 'self, operation, monkeypatch' 'self, operation, monkeypatch, request' \
+      --replace-fail 'module = gemm_operation if operation == "gemm" else grouped_gemm_operation' \
+        'dtype = torch.get_default_dtype()
+            request.addfinalizer(lambda: torch.set_default_dtype(dtype))
+            torch.set_default_dtype(torch.float64)
+            module = gemm_operation if operation == "gemm" else grouped_gemm_operation'
+  '';
+
   enabledTestPaths = [ "test/unit" ];
   disabledTestPaths = jaxTestPaths;
   disabledTests = gpuTests;
diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch b/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
index 66954e0b190f..c9b1989f9403 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
@@ -1,229 +1,126 @@
-From 795b006d4afb17228d837a984a3921e3a8b225e6 Mon Sep 17 00:00:00 2001
-From: Connor Baker <ConnorBaker01@gmail.com>
-Date: Wed, 21 Oct 2026 19:52:00 -0700
-Subject: [PATCH] [Operators] Import torch only where the blockscaled GEMM
- kernels need it
-
-nvidia-cutlass-operators makes torch an optional dependency (the "torch"
-extra), and the operators package checks is_torch_available() before
-importing it. But importing cutlass.operators loads the CuTe DSL GEMM
-provider, which imports the sm107 dense blockscaled GEMM kernels, and their
-modules import torch and cutlass.torch unconditionally. Without torch,
-`import cutlass.operators` fails with "CuTeDSLProvider is unavailable".
-
-Only the reference implementations and the test harness in these modules use
-torch, not the kernels, so import torch and cutlass.torch only when torch is
-installed, as find_spec, which is_torch_available() uses, reports. Quote the
-torch.Tensor annotations of those helpers, which are evaluated when the
-functions are defined.
-
-Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
----
- ...kwell_blockscaled_dense_gemm_persistent.py | 51 +++++++++++--------
- .../base/dense_blockscaled_gemm_persistent.py | 17 +++++--
- .../gemm/dense_blockscaled_gemm_universal.py  | 11 +++-
- 3 files changed, 50 insertions(+), 29 deletions(-)
+--- a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
++++ b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
+@@ -29,4 +29,5 @@
 
-diff --git a/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py b/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
-index bbc2a67..3f1b534 100644
---- a/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
-+++ b/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
-@@ -27,16 +27,15 @@
- # OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
- 
  import argparse
 +import importlib.util
- from typing import Type, Tuple, Union, Literal
- 
+ import os
+ import sys
+@@ -35,5 +36,4 @@
+
  import cuda.bindings.driver as cuda
 -import torch
- 
+
  import cutlass
- import cutlass.cute as cute
- from cutlass import testing
+@@ -44,5 +44,4 @@
  from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
+ from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
 -import cutlass.torch as cutlass_torch
  import cutlass.utils as utils
  import cutlass.pipeline as pipeline
- from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
-@@ -44,6 +43,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
+@@ -52,4 +51,9 @@
+ import cutlass.utils.rubin_helpers as sm107_utils
  import cutlass.utils.blockscaled_layout as blockscaled_utils
- from cutlass.cute.runtime import make_ptr
- 
-+# Only the reference implementation and the test harness in this file use torch; the
-+# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
-+# torch.
++
 +if importlib.util.find_spec("torch") is not None:
 +    import torch
 +
 +    import cutlass.torch as cutlass_torch
-+
- 
- """
- This example provides an experimental implementation of the SM100 batched dense blockscaled GEMM kernel, please note that the APIs and implementation details related to this kernel may change in future releases.
-@@ -2412,11 +2419,11 @@ def to_blocked(input_matrix):
- 
- # Reference implementation of the persistent dense blockscaled GEMM operation (emulated version)
- def reference_scaled_mm_emulated(
--    a: torch.Tensor,
--    b: torch.Tensor,
--    sfa: torch.Tensor,
--    sfb: torch.Tensor,
--    c: torch.Tensor,
-+    a: "torch.Tensor",
-+    b: "torch.Tensor",
-+    sfa: "torch.Tensor",
-+    sfb: "torch.Tensor",
-+    c: "torch.Tensor",
-     mnkl: Tuple[int, int, int, int],
-     sf_vec_size: int,
-     c_dtype: Type[cutlass.Numeric],
-@@ -2442,11 +2449,11 @@ def reference_scaled_mm_emulated(
- 
- # Reference implementation of the persistent dense blockscaled GEMM operation (non-emulated version)
- def reference_scaled_mm(
--    a: torch.Tensor,
--    b: torch.Tensor,
--    sfa: torch.Tensor,
--    sfb: torch.Tensor,
--    c: torch.Tensor,
-+    a: "torch.Tensor",
-+    b: "torch.Tensor",
-+    sfa: "torch.Tensor",
-+    sfb: "torch.Tensor",
-+    c: "torch.Tensor",
-     mnkl: Tuple[int, int, int, int],
-     c_dtype: Type[cutlass.Numeric],
- ):
-@@ -2475,11 +2482,11 @@ def reference_scaled_mm(
- 
+
+ if __name__ == "__main__":
+@@ -2739,7 +2743,7 @@
  # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (emulated version)
- def construct_cute_pointers_emulated(
--    a: torch.Tensor,
--    b: torch.Tensor,
--    sfa: torch.Tensor,
--    sfb: torch.Tensor,
--    c: torch.Tensor,
-+    a: "torch.Tensor",
-+    b: "torch.Tensor",
-+    sfa: "torch.Tensor",
-+    sfb: "torch.Tensor",
-+    c: "torch.Tensor",
-     a_dtype: Type[cutlass.Numeric],
-     b_dtype: Type[cutlass.Numeric],
-     sf_dtype: Type[cutlass.Numeric],
-@@ -2524,11 +2531,11 @@ def construct_cute_pointers_emulated(
- 
- # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (non-emulated version)
- def construct_cute_pointers(
+ def construct_abc_cute_pointers_emulated(
 -    a: torch.Tensor,
 -    b: torch.Tensor,
--    sfa: torch.Tensor,
--    sfb: torch.Tensor,
 -    c: torch.Tensor,
 +    a: "torch.Tensor",
 +    b: "torch.Tensor",
-+    sfa: "torch.Tensor",
-+    sfb: "torch.Tensor",
 +    c: "torch.Tensor",
      a_dtype: Type[cutlass.Numeric],
      b_dtype: Type[cutlass.Numeric],
-     sf_dtype: Type[cutlass.Numeric],
-diff --git a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
-index ba56bc4..b7cc66e 100644
---- a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
-+++ b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
-@@ -28,13 +28,13 @@
- 
- 
+--- a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
++++ b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
+@@ -29,4 +29,5 @@
+
  import argparse
 +import importlib.util
  import os
  import sys
- from pathlib import Path
- from typing import Tuple, Type, Union, Literal, Optional, NamedTuple
- 
+@@ -35,5 +36,4 @@
+
  import cuda.bindings.driver as cuda
 -import torch
- 
+
  import cutlass
- import cutlass.cute as cute
-@@ -42,7 +42,6 @@ from cutlass import testing
- from cutlass.cute.runtime import from_dlpack, make_ptr
- from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
+@@ -44,5 +44,4 @@
+ from cutlass.cute.nvgpu import tcgen05, OperandMajorMode
  from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
 -import cutlass.torch as cutlass_torch
  import cutlass.utils as utils
- import cutlass.pipeline as pipeline
- from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
-@@ -50,6 +49,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
- import cutlass.utils.rubin_helpers as sm107_utils
+ import cutlass.utils.blackwell_helpers as sm100_utils
+@@ -50,4 +49,9 @@
  import cutlass.utils.blockscaled_layout as blockscaled_utils
- 
-+# Only the reference implementation and the test harness in this file use torch; the
-+# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
-+# torch.
+ from cutlass.kernels.utils import tile_scheduler
++
 +if importlib.util.find_spec("torch") is not None:
 +    import torch
 +
 +    import cutlass.torch as cutlass_torch
-+
+
  if __name__ == "__main__":
-     current_dir = Path(__file__).resolve().parent
-     sys.path.insert(0, str(current_dir / "../../../../../"))
-@@ -2463,9 +2470,9 @@ def create_scale_factor_tensor(l, mn, k, sf_vec_size, dtype, torch_tensor_f32):
- 
- # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (emulated version)
- def construct_abc_cute_pointers_emulated(
--    a: torch.Tensor,
--    b: torch.Tensor,
--    c: torch.Tensor,
-+    a: "torch.Tensor",
-+    b: "torch.Tensor",
-+    c: "torch.Tensor",
-     a_dtype: Type[cutlass.Numeric],
-     b_dtype: Type[cutlass.Numeric],
-     c_dtype: Type[cutlass.Numeric],
-diff --git a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
-index 02baaeb..2fa826e 100644
---- a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
-+++ b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
-@@ -28,13 +28,13 @@
- 
- 
+--- a/operators/cutlass/kernels/rubin/grouped_gemm/sm107_contiguous_grouped_blockscaled_gemm.py
++++ b/operators/cutlass/kernels/rubin/grouped_gemm/sm107_contiguous_grouped_blockscaled_gemm.py
+@@ -37,4 +37,5 @@
+
  import argparse
 +import importlib.util
  import os
- import sys
- from pathlib import Path
- from typing import Tuple, Type, Union, Literal, Optional
- 
- import cuda.bindings.driver as cuda
--import torch
- 
- import cutlass
+ import re
+@@ -46,5 +47,4 @@
  import cutlass.cute as cute
-@@ -42,12 +42,19 @@ from cutlass import testing
- from cutlass.cute.runtime import make_ptr
- from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
- from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
+ import cutlass.pipeline as pipeline
 -import cutlass.torch as cutlass_torch
  import cutlass.utils as utils
  import cutlass.utils.blackwell_helpers as sm100_utils
- import cutlass.utils.rubin_helpers as sm107_utils
- import cutlass.utils.blockscaled_layout as blockscaled_utils
- 
-+# Only the reference implementation and the test harness in this file use torch; the
-+# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
-+# torch.
+@@ -56,9 +56,13 @@
+     epilogue_smem_copy_and_partition,
+ )
+-import torch
+ from cutlass.cute.nvgpu import cpasync, tcgen05
+ from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
+ from cutlass.cute.runtime import from_dlpack
+ from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
++
 +if importlib.util.find_spec("torch") is not None:
 +    import torch
 +
 +    import cutlass.torch as cutlass_torch
+
+
+--- a/operators/cutlass/operators/providers/cutedsl/evt/converter.py
++++ b/operators/cutlass/operators/providers/cutedsl/evt/converter.py
+@@ -49,6 +49,4 @@
+ from collections.abc import Callable
+
+-import torch
+-
+ from cutlass.operators.arguments.epilogue import Load, Store
+ from cutlass.operators.fusion.ir import DAGIR, LoadNode, StoreNode, TopoVisitorNode
+@@ -67,5 +65,9 @@
+ from cutlass.operators.providers.cutedsl.evt import efc
+ from cutlass.operators.status import Status
++from cutlass.operators.utils.common import is_torch_available
+ from cutlass.operators.utils.dtype import get_torch_to_cutlass_dtype_map
 +
- if __name__ == "__main__":
-     current_dir = Path(__file__).resolve().parent
-     sys.path.insert(0, str(current_dir / "../../../../"))
--- 
-2.43.0
++if is_torch_available():
++    import torch
 
+ # Name of the ``efc_config`` method implementing each gated linear unit.  The
+@@ -688,5 +690,5 @@
+                 dest = tensors.get(meta.name) if tensors is not None else None
+                 dest_dtype = getattr(dest, "dtype", None)
+-                if isinstance(dest_dtype, torch.dtype):
++                if is_torch_available() and isinstance(dest_dtype, torch.dtype):
+                     dest_dtype = get_torch_to_cutlass_dtype_map().get(dest_dtype)
+                 if not hasattr(dest_dtype, "width"):
