From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nvidia-cutlass-operators: 0.3.0 -> 0.4.1
Date: Sat, 26 Dec 2026 02:37:36 +0000
Message-ID: <607476.patch.7cf97902dfc5@nixpkgs.nixlore.dev>
In-Reply-To: <607476@nixpkgs.nixlore.dev>
References: <607476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607476/commits/7cf97902dfc5f0fe984558681acab2f643a63e0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cutlass/compare/v4.8.1...v4.9.1

Changelog: https://github.com/NVIDIA/cutlass/releases/tag/v4.9.1

Add the new profiler and test dependencies, and rebase and extend the optional-torch patch for the new provider modules.
---
 .../nvidia-cutlass-operators/default.nix      |  47 +++-
 .../import-torch-only-where-needed.patch      | 234 ++++++++----------
 2 files changed, 139 insertions(+), 142 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
index 7b1b9e827b1e..5426f5e6ad94 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cudaPackages,
   writeShellApplication,
@@ -11,6 +12,7 @@
   apache-tvm-ffi,
   networkx,
   nvidia-cutlass-dsl,
+  pyyaml,
 
   # optional-dependencies
   nvidia-matmul-heuristics,
@@ -18,6 +20,7 @@
   torch-c-dlpack-ext,
 
   # tests
+  cuda-bindings,
   pytestCheckHook,
 }:
 
@@ -46,24 +49,37 @@ let
     # test/unit/test_heuristics_nvmatmul.py: queries the CUDA device
     "TestEndToEndRank"
   ];
+
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # RuntimeError: Failed to initialize cpuinfo!
+  aarch64CpuinfoTestPaths =
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+      [
+        "test/unit/test_blockscaled_efc_operator_metadata.py::test_blockscaled_efc_rejects[f16_operands]"
+        "test/unit/test_efc_operator_metadata.py::test_sm107_efc_requires_fp8_operands[f16]"
+        "test/unit/test_metadata.py::TestIndexPtrGroupedGemmOperandsMetadata::test_rejects_per_group_scale_epilogue_dtype[global_scale_a]"
+        "test/unit/test_metadata.py::TestIndexPtrGroupedGemmOperandsMetadata::test_rejects_per_group_scale_epilogue_dtype[global_scale_b]"
+        "test/unit/test_profiler.py::TestArgumentOrientedProfiler::test_operand_seed_is_independent_of_invocation_and_sweep[gemm]"
+        "test/unit/test_profiler.py::TestArgumentOrientedProfiler::test_operand_seed_is_independent_of_invocation_and_sweep[grouped_gemm]"
+      ];
 in
 buildPythonPackage (finalAttrs: {
   pname = "nvidia-cutlass-operators";
   # `__version__` of cutlass.operators, which is versioned independently of CUTLASS. A cudaPackages.cutlass update that
   # changes `__version__` breaks this package (pythonMetadataCheckHook) until passthru.updateScript is run, so run it in
   # the same change.
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   # cudaPackages.cutlass's source, so that Nixpkgs has one CUTLASS
   inherit (cudaPackages.cutlass) src;
 
-  # Both are open upstream PRs, so they are vendored: each is the `git format-patch -1` of its PR's commit. Drop them
-  # once a CUTLASS release includes them.
+  # These are unmerged upstream PRs, so they are vendored. Drop them once a CUTLASS release includes them.
   patches = [
     # Import torch only where the blockscaled GEMM kernels need it, so `import cutlass.operators` works without the torch
-    # extra
-    # https://github.com/NVIDIA/cutlass/pull/3768 (open, a draft), commit 795b006d4afb17228d837a984a3921e3a8b225e6
+    # extra. The PR was closed without merging; the patch is rebased onto v4.9.1 and extended to
+    # new provider modules from commit 795b006d4afb17228d837a984a3921e3a8b225e6.
+    # https://github.com/NVIDIA/cutlass/pull/3768
     ./import-torch-only-where-needed.patch
     # pytest 9 moved running_on_ci from _pytest.assertion.util to _pytest.compat (test/utils, used by passthru.gpuCheck)
     # https://github.com/NVIDIA/cutlass/pull/3744 (open), commit 0da587a179827cec76a44a51e01fa37b5aa526d2
@@ -79,6 +95,7 @@ buildPythonPackage (finalAttrs: {
     apache-tvm-ffi
     networkx
     nvidia-cutlass-dsl
+    pyyaml
   ];
 
   # The jax extra is left out: jax is a large dependency for an alternative frontend.
@@ -92,6 +109,7 @@ buildPythonPackage (finalAttrs: {
 
   # The tests exercise both extras.
   nativeCheckInputs = [
+    cuda-bindings
     pytestCheckHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
@@ -101,7 +119,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "cutlass.operators" ];
 
   enabledTestPaths = [ "test/unit" ];
-  disabledTestPaths = jaxTestPaths;
+  disabledTestPaths = jaxTestPaths ++ aarch64CpuinfoTestPaths;
   disabledTests = gpuTests;
 
   passthru = {
@@ -159,13 +177,16 @@ buildPythonPackage (finalAttrs: {
         "test/unit"
         "test/integration"
       ];
-      disabledTestPaths = jaxTestPaths ++ [
-        # Executes the example notebooks with Jupyter
-        "test/integration/test_notebooks.py"
-
-        # Asserts host-side launch overhead stays under wall-clock thresholds
-        "test/integration/test_overhead.py"
-      ];
+      disabledTestPaths =
+        jaxTestPaths
+        ++ aarch64CpuinfoTestPaths
+        ++ [
+          # Executes the example notebooks with Jupyter
+          "test/integration/test_notebooks.py"
+
+          # Asserts host-side launch overhead stays under wall-clock thresholds
+          "test/integration/test_overhead.py"
+        ];
       disabledTests = [ ];
     });
   };
diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch b/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
index 66954e0b190f..969eb6488df7 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
@@ -6,7 +6,7 @@ Subject: [PATCH] [Operators] Import torch only where the blockscaled GEMM
 
 nvidia-cutlass-operators makes torch an optional dependency (the "torch"
 extra), and the operators package checks is_torch_available() before
-importing it. But importing cutlass.operators loads the CuTe DSL GEMM
+importing it. But `import cutlass.operators` loads the CuTe DSL GEMM
 provider, which imports the sm107 dense blockscaled GEMM kernels, and their
 modules import torch and cutlass.torch unconditionally. Without torch,
 `import cutlass.operators` fails with "CuTeDSLProvider is unavailable".
@@ -17,124 +17,23 @@ installed, as find_spec, which is_torch_available() uses, reports. Quote the
 torch.Tensor annotations of those helpers, which are evaluated when the
 functions are defined.
 
+Rebased onto CUTLASS 4.9.1 and extended to the new grouped GEMM kernel and
+EFC converter. The Blackwell base module no longer uses torch upstream.
+
 Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
 ---
- ...kwell_blockscaled_dense_gemm_persistent.py | 51 +++++++++++--------
- .../base/dense_blockscaled_gemm_persistent.py | 17 +++++--
- .../gemm/dense_blockscaled_gemm_universal.py  | 11 +++-
- 3 files changed, 50 insertions(+), 29 deletions(-)
-
-diff --git a/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py b/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
-index bbc2a67..3f1b534 100644
---- a/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
-+++ b/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
-@@ -27,16 +27,15 @@
- # OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
- 
- import argparse
-+import importlib.util
- from typing import Type, Tuple, Union, Literal
- 
- import cuda.bindings.driver as cuda
--import torch
- 
- import cutlass
- import cutlass.cute as cute
- from cutlass import testing
- from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
--import cutlass.torch as cutlass_torch
- import cutlass.utils as utils
- import cutlass.pipeline as pipeline
- from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
-@@ -44,6 +43,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
- import cutlass.utils.blockscaled_layout as blockscaled_utils
- from cutlass.cute.runtime import make_ptr
- 
-+# Only the reference implementation and the test harness in this file use torch; the
-+# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
-+# torch.
-+if importlib.util.find_spec("torch") is not None:
-+    import torch
-+
-+    import cutlass.torch as cutlass_torch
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
- # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (emulated version)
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
+ .../base/dense_blockscaled_gemm_persistent.py      | 17 ++++++++++------
+ .../gemm/dense_blockscaled_gemm_universal.py       | 11 ++++++++---
+ .../sm107_contiguous_grouped_blockscaled_gemm.py   | 11 ++++++++---
+ .../operators/providers/cutedsl/evt/converter.py   |  9 ++++++---
+ 4 files changed, 36 insertions(+), 12 deletions(-)
+
 diff --git a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
-index ba56bc4..b7cc66e 100644
+index 2a6cd559..04a08dc1 100644
 --- a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
 +++ b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
 @@ -28,13 +28,13 @@
- 
+
  
  import argparse
 +import importlib.util
@@ -142,24 +41,24 @@ index ba56bc4..b7cc66e 100644
  import sys
  from pathlib import Path
  from typing import Tuple, Type, Union, Literal, Optional, NamedTuple
- 
+
  import cuda.bindings.driver as cuda
 -import torch
- 
+
  import cutlass
  import cutlass.cute as cute
-@@ -42,7 +42,6 @@ from cutlass import testing
+@@ -43,7 +43,6 @@ from cutlass.cutlass_dsl import Boolean, Int32
  from cutlass.cute.runtime import from_dlpack, make_ptr
  from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
  from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
 -import cutlass.torch as cutlass_torch
  import cutlass.utils as utils
  import cutlass.pipeline as pipeline
- from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
-@@ -50,6 +49,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
+ from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait, PipelineEmpty
+@@ -52,6 +51,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
  import cutlass.utils.rubin_helpers as sm107_utils
  import cutlass.utils.blockscaled_layout as blockscaled_utils
- 
+
 +# Only the reference implementation and the test harness in this file use torch; the
 +# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
 +# torch.
@@ -171,8 +70,8 @@ index ba56bc4..b7cc66e 100644
  if __name__ == "__main__":
      current_dir = Path(__file__).resolve().parent
      sys.path.insert(0, str(current_dir / "../../../../../"))
-@@ -2463,9 +2470,9 @@ def create_scale_factor_tensor(l, mn, k, sf_vec_size, dtype, torch_tensor_f32):
- 
+@@ -2738,9 +2745,9 @@ def create_scale_factor_tensor(l, mn, k, sf_vec_size, dtype, torch_tensor_f32):
+
  # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (emulated version)
  def construct_abc_cute_pointers_emulated(
 -    a: torch.Tensor,
@@ -185,11 +84,11 @@ index ba56bc4..b7cc66e 100644
      b_dtype: Type[cutlass.Numeric],
      c_dtype: Type[cutlass.Numeric],
 diff --git a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
-index 02baaeb..2fa826e 100644
+index 6f018e54..eca9bc6b 100644
 --- a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
 +++ b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
 @@ -28,13 +28,13 @@
- 
+
  
  import argparse
 +import importlib.util
@@ -197,22 +96,23 @@ index 02baaeb..2fa826e 100644
  import sys
  from pathlib import Path
  from typing import Tuple, Type, Union, Literal, Optional
- 
+
  import cuda.bindings.driver as cuda
 -import torch
- 
+
  import cutlass
  import cutlass.cute as cute
-@@ -42,12 +42,19 @@ from cutlass import testing
+@@ -43,13 +43,20 @@ from cutlass.cutlass_dsl import Boolean, Int32
  from cutlass.cute.runtime import make_ptr
- from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
+ from cutlass.cute.nvgpu import tcgen05, OperandMajorMode
  from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
 -import cutlass.torch as cutlass_torch
  import cutlass.utils as utils
  import cutlass.utils.blackwell_helpers as sm100_utils
  import cutlass.utils.rubin_helpers as sm107_utils
  import cutlass.utils.blockscaled_layout as blockscaled_utils
- 
+ from cutlass.kernels.utils import tile_scheduler
+
 +# Only the reference implementation and the test harness in this file use torch; the
 +# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
 +# torch.
@@ -224,6 +124,82 @@ index 02baaeb..2fa826e 100644
  if __name__ == "__main__":
      current_dir = Path(__file__).resolve().parent
      sys.path.insert(0, str(current_dir / "../../../../"))
+diff --git a/operators/cutlass/kernels/rubin/grouped_gemm/sm107_contiguous_grouped_blockscaled_gemm.py b/operators/cutlass/kernels/rubin/grouped_gemm/sm107_contiguous_grouped_blockscaled_gemm.py
+index 6af0c454..5546a2c4 100644
+--- a/operators/cutlass/kernels/rubin/grouped_gemm/sm107_contiguous_grouped_blockscaled_gemm.py
++++ b/operators/cutlass/kernels/rubin/grouped_gemm/sm107_contiguous_grouped_blockscaled_gemm.py
+@@ -36,6 +36,7 @@ combining:
+ """
+
+ import argparse
++import importlib.util
+ import os
+ import re
+ from typing import Tuple, Type, Union, Optional, NamedTuple
+@@ -45,7 +46,6 @@ import cuda.bindings.driver as cuda
+ import cutlass
+ import cutlass.cute as cute
+ import cutlass.pipeline as pipeline
+-import cutlass.torch as cutlass_torch
+ import cutlass.utils as utils
+ import cutlass.utils.blackwell_helpers as sm100_utils
+ import cutlass.utils.rubin_helpers as sm107_utils
+@@ -55,12 +55,19 @@ from cutlass.utils.gemm.sm100 import (
+     epilogue_tmem_copy_and_partition,
+     epilogue_smem_copy_and_partition,
+ )
+-import torch
+ from cutlass.cute.nvgpu import cpasync, tcgen05
+ from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
+ from cutlass.cute.runtime import from_dlpack
+ from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
+
++# Only the reference implementation and the test harness in this file use torch; the
++# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
++# torch.
++if importlib.util.find_spec("torch") is not None:
++    import torch
++
++    import cutlass.torch as cutlass_torch
++
+
+ class S2TCopyBundle(NamedTuple):
+     """Bundle of tiled copy and partitioned tensors for smem-to-tmem copies."""
+diff --git a/operators/cutlass/operators/providers/cutedsl/evt/converter.py b/operators/cutlass/operators/providers/cutedsl/evt/converter.py
+index 535e7e07..33586cc4 100644
+--- a/operators/cutlass/operators/providers/cutedsl/evt/converter.py
++++ b/operators/cutlass/operators/providers/cutedsl/evt/converter.py
+@@ -48,8 +48,6 @@ tracks the upstream example (see ``evt/efc/``).
+
+ from collections.abc import Callable
+
+-import torch
+-
+ from cutlass.operators.arguments.epilogue import Load, Store
+ from cutlass.operators.fusion.ir import DAGIR, LoadNode, StoreNode, TopoVisitorNode
+ from cutlass.operators.fusion.ir.load_nodes import (
+@@ -66,8 +64,13 @@ from cutlass.operators.fusion.ir.store_nodes import (
+ from cutlass.operators.fusion.library import ActivationOp, FunctionalOp, GatedOp
+ from cutlass.operators.providers.cutedsl.evt import efc
+ from cutlass.operators.status import Status
++from cutlass.operators.utils.common import is_torch_available
+ from cutlass.operators.utils.dtype import get_torch_to_cutlass_dtype_map
+
++# Only normalize torch dtypes when torch is installed; discovery supports other frameworks too.
++if is_torch_available():
++    import torch
++
+ # Name of the ``efc_config`` method implementing each gated linear unit.  The
+ # method is nullary: it calls ``accum_split`` itself rather than consuming a
+ # value, because the split has to happen on the register fragment, before the
+@@ -687,7 +690,7 @@ class EFCConverter:
+                 # the trace-time check stays the authoritative gate.
+                 dest = tensors.get(meta.name) if tensors is not None else None
+                 dest_dtype = getattr(dest, "dtype", None)
+-                if isinstance(dest_dtype, torch.dtype):
++                if is_torch_available() and isinstance(dest_dtype, torch.dtype):
+                     dest_dtype = get_torch_to_cutlass_dtype_map().get(dest_dtype)
+                 if not hasattr(dest_dtype, "width"):
+                     dest_dtype = None
 -- 
 2.43.0
-
