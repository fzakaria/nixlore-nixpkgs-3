From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] python3Packages.cuda-tile.gpuCheck: scope skips to GPU and compiler
Date: Mon, 28 Dec 2026 03:58:48 +0000
Message-ID: <608339.patch.041fa4e7ebb5@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/041fa4e7ebb5487ba17e053c50b744a94cd3ee74
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035848.qeNP7yZWQD7lOwg8Ye5aVtiBGZsJaVb3Omava8JZ3T0@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-tile/benchmark-memory.patch          | 88 +++++++++++++++++++
 .../python-modules/cuda-tile/default.nix      | 50 +++++------
 2 files changed, 112 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/cuda-tile/benchmark-memory.patch

diff --git a/pkgs/development/python-modules/cuda-tile/benchmark-memory.patch b/pkgs/development/python-modules/cuda-tile/benchmark-memory.patch
new file mode 100644
index 000000000000..8bd40ca26048
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-tile/benchmark-memory.patch
@@ -0,0 +1,88 @@
+From ac91f60ba2997f044afd79c6a92be95b7ca93934 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Mon, 28 Dec 2026 06:23:39 -0800
+Subject: [PATCH] Skip layer norm and vector add benchmarks that exceed GPU
+ memory
+
+Assisted-by: Freehand (OpenAI gpt-6.3-astra)
+Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
+---
+ test/bench_layer_norm.py |  3 ++-
+ test/bench_vec_add.py    |  3 ++-
+ test/util.py             | 14 +++++++++++++-
+ 3 files changed, 17 insertions(+), 3 deletions(-)
+
+diff --git a/test/bench_layer_norm.py b/test/bench_layer_norm.py
+index 6c9e94a..e63a44d 100644
+--- a/test/bench_layer_norm.py
++++ b/test/bench_layer_norm.py
+@@ -10,7 +10,7 @@ import pytest
+
+ from kernels.layer_norm import layer_norm_bwd_dwdb, layer_norm_fwd, layer_norm_bwd_dx_partial_dwdb
+ from conftest import dtype_id, shape_id
+-from util import estimate_bench_iter
++from util import estimate_bench_iter, require_benchmark_memory
+
+
+ @pytest.mark.benchmark(group='layer_norm')
+@@ -29,6 +29,7 @@ from util import estimate_bench_iter
+ ])
+ @pytest.mark.parametrize("mode", ["forward", "backward"])
+ def bench_layer_norm(shape, dtype, mode, backend, benchmark):
++    require_benchmark_memory(shape, dtype, live_tensors=7 if mode == "backward" else 6)
+     weight = torch.randn(shape[-1], dtype=dtype, device='cuda:0', requires_grad=True)
+     bias = torch.randn(shape[-1], dtype=dtype, device='cuda:0', requires_grad=True)
+     x = -2.3 + 0.5 * torch.randn(shape, dtype=dtype, device='cuda:0')
+diff --git a/test/bench_vec_add.py b/test/bench_vec_add.py
+index 35c24ad..3ea7025 100644
+--- a/test/bench_vec_add.py
++++ b/test/bench_vec_add.py
+@@ -6,7 +6,7 @@ from conftest import dtype_id, shape_size_id
+ import torch
+ import pytest
+
+-from util import estimate_bench_iter
++from util import estimate_bench_iter, require_benchmark_memory
+ from kernels.vec_add import vec_add
+
+
+@@ -39,6 +39,7 @@ def dtype(request):
+ @pytest.mark.parametrize("use_gather", [False, True], ids=["load", "gather"])
+ @pytest.mark.benchmark(group='vec_add')
+ def bench_vec_add(shape, dtype, use_gather, backend, benchmark):
++    require_benchmark_memory(shape, dtype, live_tensors=4)
+     if len(shape) == 1:
+         n = shape[0]
+         a = torch.randn((n,), dtype=dtype, device="cuda:0")
+diff --git a/test/util.py b/test/util.py
+index 575d751..fbcea80 100644
+--- a/test/util.py
++++ b/test/util.py
+@@ -15,7 +15,7 @@ import pytest
+ import torch
+ import numpy as np
+ from typing import Union, Optional
+-from math import ceil
++from math import ceil, prod
+ import struct
+ from torch.testing import make_tensor
+ import cuda.tile as ct
+@@ -209,6 +209,18 @@ def benchmark_eager_runner(f, args, kwargs):
+     return runner
+
+
++def require_benchmark_memory(shape, dtype, *, live_tensors):
++    # assert_close also needs space for error tensors and boolean masks.
++    numel = prod(shape)
++    required = numel * ((live_tensors + 3) * dtype.itemsize + 4)
++    # Leave room for the CUDA context and allocator overhead.
++    required += required // 8
++    capacity = torch.cuda.get_device_properties(0).total_memory
++    if capacity < required:
++        pytest.skip(f"Benchmark needs about {required / 2**30:.1f} GiB of GPU memory, "
++                    f"device 0 has {capacity / 2**30:.1f} GiB")
++
++
+ def estimate_bench_iter(f, tuple_of_args, cudagraph=False):
+     warmup_iter_guess = 5
+     min_round_time_ms = 100
diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 4705509ababc..3006308bcb15 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -146,38 +146,36 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   # Run the benchmarks once as tests, without timing them
   pytestFlags = [ "--benchmark-disable" ];
 
-  # The benchmarks look up their tuned configurations by GPU name, which they otherwise get from nvidia-smi
-  preCheck = ''
-    export CUDA_TILE_BENCHMARK_GPU_NAME="$(python -c 'import torch; print(torch.cuda.get_device_name(0))')"
-  '';
-
-  disabledTestPaths = [
-    # Separate packages (task_scheduling, tile_preview, cuda-lang), not installed here; upstream's CI ignores them too
-    "experimental"
-
-    # tileiras SIGSEGVs compiling this argmin variant on sm89.
-    "test/test_reduction.py::test_reduce_argmaxmin[argmax-False-i16-16-shape1]"
-  ];
-
-  disabledTests = [
-    # Deselected by upstream's CI too
-    "int64_index"
-    # These need more memory than a 24 GiB GPU has: a 65536x16384 layer norm, and float32 vector adds of 2^30 elements
-    # (in each layout). Failed tests keep their tensors alive (through their tracebacks), so they also made later
-    # benchmarks run out of memory.
-    "64K-16K"
-    "1G-1G-f32"
-    "1G-1Mx1K-f32"
-    "1G-8Mx128-f32"
-    "1G-32Mx32-f32"
-  ];
-
   # Tests require access to a physical GPU
   doCheck = false;
 
   passthru.gpuCheck = cuda-tile.overridePythonAttrs {
     requiredSystemFeatures = [ "cuda" ];
     doCheck = true;
+
+    # https://github.com/NVIDIA/cutile-python/pull/176
+    patches = [ ./benchmark-memory.patch ];
+
+    # The benchmarks look up their tuned configurations by GPU name, which they otherwise get from nvidia-smi
+    preCheck = ''
+      export CUDA_TILE_BENCHMARK_GPU_NAME="$(python -c 'import torch; print(torch.cuda.get_device_name(0))')"
+    ''
+    # https://github.com/NixOS/nixpkgs/pull/606786
+    + lib.optionalString (cudaPackages.cuda_tileiras.version == "13.5.79") ''
+      if [[ $(python -c 'import torch; print(torch.cuda.get_device_capability(0))') == '(8, 9)' ]]; then
+        appendToVar disabledTestPaths 'test/test_reduction.py::test_reduce_argmaxmin[argmax-False-i16-16-shape1]'
+      fi
+    '';
+
+    disabledTestPaths = [
+      # Separate packages (task_scheduling, tile_preview, cuda-lang), not installed here; upstream's CI ignores them too
+      "experimental"
+    ];
+
+    disabledTests = [
+      # Deselected by upstream's CI too
+      "int64_index"
+    ];
   };
 
   meta = {
