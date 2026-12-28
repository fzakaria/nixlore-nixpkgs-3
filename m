From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] python3Packages.cuda-tile.gpuCheck: use FP32 reductions for FP16 matmul validation
Date: Mon, 28 Dec 2026 03:58:50 +0000
Message-ID: <608339.patch.78c1ccc5ea44@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/78c1ccc5ea4456f3853a3813d68faca0bb41635a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/cuda-tile/default.nix      |  8 +++-
 .../cuda-tile/fp16-matmul-reference.patch     | 47 +++++++++++++++++++
 2 files changed, 53 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/cuda-tile/fp16-matmul-reference.patch

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 3f8a66679d56..47654af5f03a 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -151,8 +151,12 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     requiredSystemFeatures = [ "cuda" ];
     doCheck = true;
 
-    # https://github.com/NVIDIA/cutile-python/pull/176
-    patches = [ ./benchmark-memory.patch ];
+    patches = [
+      # https://github.com/NVIDIA/cutile-python/pull/176
+      ./benchmark-memory.patch
+      # https://github.com/NVIDIA/cutile-python/pull/177
+      ./fp16-matmul-reference.patch
+    ];
 
     # The benchmarks look up their tuned configurations by GPU name, which they otherwise get from nvidia-smi
     preCheck = ''
diff --git a/pkgs/development/python-modules/cuda-tile/fp16-matmul-reference.patch b/pkgs/development/python-modules/cuda-tile/fp16-matmul-reference.patch
new file mode 100644
index 000000000000..606f74ab69e3
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-tile/fp16-matmul-reference.patch
@@ -0,0 +1,47 @@
+From 7ed6df72ef7ac54c3923da8c9d91840437088825 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Mon, 28 Dec 2026 08:24:26 -0800
+Subject: [PATCH] Use FP32 reductions when validating FP16 matmul benchmarks
+
+Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
+Assisted-by: Freehand (OpenAI gpt-6.3-astra)
+---
+ test/bench_matmul.py | 17 ++++++++++++++++-
+ 1 file changed, 16 insertions(+), 1 deletion(-)
+
+diff --git a/test/bench_matmul.py b/test/bench_matmul.py
+index 1460b10..29dc7f2 100644
+--- a/test/bench_matmul.py
++++ b/test/bench_matmul.py
+@@ -10,4 +10,5 @@ from util import (
+     estimate_bench_iter, require_hopper_or_newer, torch_use_tf32_matmul, require_blackwell_or_newer)
+
++from contextlib import contextmanager, nullcontext
+ from itertools import product
+ from functools import cache
+@@ -25,4 +26,16 @@ from cuda.tile._bytecode.version import BytecodeVersion
+
+
++@contextmanager
++def _fp32_reduction():
++    matmul = torch.backends.cuda.matmul
++    reduced = matmul.allow_fp16_reduced_precision_reduction
++    split_k = matmul.allow_fp16_reduced_precision_reduction_split_k
++    try:
++        matmul.allow_fp16_reduced_precision_reduction = (False, split_k)
++        yield
++    finally:
++        matmul.allow_fp16_reduced_precision_reduction = (reduced, split_k)
++
++
+ def _run_matmul_benchmark(shape, dtype, backend, benchmark,
+                           extra_args=(), atol=1e-3, rtol=1e-3):
+@@ -34,5 +47,7 @@ def _run_matmul_benchmark(shape, dtype, backend, benchmark,
+     args = (A, B, C) + extra_args
+
+-    with torch_use_tf32_matmul():
++    # Match cuTile's FP32 accumulation during validation only, not during timing.
++    reduction = _fp32_reduction() if dtype == torch.float16 else nullcontext()
++    with torch_use_tf32_matmul(), reduction:
+         backend(*args)
+         torch.testing.assert_close(C, A @ B, atol=atol, rtol=rtol)
