From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] python3Packages.nvidia-matmul-heuristics: 0.1.0.27 -> 0.2.1.3
Date: Mon, 28 Dec 2026 03:58:28 +0000
Message-ID: <608339.patch.944c8ba1e74d@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/944c8ba1e74d675414acbb4a52580b41ca4051db
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035828.ggBfoKItoGmz97CYZgtjK2J3hhysZFdpeTBBh5J_nuc@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../nvidia-matmul-heuristics/default.nix      | 31 ++++++++++++-------
 .../test_nvmatmulheuristics.py                | 16 +++++++---
 pkgs/top-level/python-packages.nix            |  4 ++-
 3 files changed, 33 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix b/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
index f5e024bd50ca..7e6a1fcaec1d 100644
--- a/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
+++ b/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
@@ -10,20 +10,33 @@
 
   # tests
   pytestCheckHook,
+
+  withLegacyVersion ? false,
 }:
 
 let
-  version = "0.1.0.27";
+  version = if withLegacyVersion then "0.1.0.27" else "0.2.1.3";
+  hashes =
+    if withLegacyVersion then
+      {
+        x86_64-linux = "sha256-QQeuVDCNkmKmsUwwmCxFxyC5xfQZa/k9rGT2c57Y+Nk=";
+        aarch64-linux = "sha256-R1zRdKrVz1tYKMyJSwf6lq169caBomMcB36/SCyS5K0=";
+      }
+    else
+      {
+        x86_64-linux = "sha256-dC7ClJ3FqhNZiR4qPp0WnjRWpjQIQ3f1zxVDAdWAtqU=";
+        aarch64-linux = "sha256-PPCsM6XyVy9ubw6kll8sDE0C/S1yCwg1C4FaDbrdjH4=";
+      };
 
   # One wheel per system, exposed as passthru.srcs so the update script refreshes every hash.
   srcs =
     lib.mapAttrs
       (
-        _:
-        { platform, hash }:
+        system: platform:
         fetchPypi {
           pname = "nvidia_matmul_heuristics";
-          inherit version platform hash;
+          inherit version platform;
+          hash = hashes.${system};
           format = "wheel";
           python = "py3";
           dist = "py3";
@@ -31,14 +44,8 @@ let
         }
       )
       {
-        x86_64-linux = {
-          platform = "manylinux_2_17_x86_64.manylinux2014_x86_64.manylinux_2_28_x86_64";
-          hash = "sha256-QQeuVDCNkmKmsUwwmCxFxyC5xfQZa/k9rGT2c57Y+Nk=";
-        };
-        aarch64-linux = {
-          platform = "manylinux_2_28_aarch64";
-          hash = "sha256-R1zRdKrVz1tYKMyJSwf6lq169caBomMcB36/SCyS5K0=";
-        };
+        x86_64-linux = "manylinux_2_17_x86_64.manylinux2014_x86_64.manylinux_2_28_x86_64";
+        aarch64-linux = "manylinux_2_28_aarch64";
       };
 in
 buildPythonPackage {
diff --git a/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py b/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py
index dcfcc79b3113..321cd0a00caa 100644
--- a/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py
+++ b/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py
@@ -1,24 +1,30 @@
 import math
+from importlib.metadata import version
 
 import pytest
 
 import nvMatmulHeuristics as mmh
 
+LEGACY = version("nvidia-matmul-heuristics").startswith("0.1.")
+
 
 def make_interface(gpu):
-    # The configuration cutlass.operators uses (cutlass/operators/heuristics/nvmatmul/_provider.py).
-    return mmh.NvMatmulHeuristicsInterfaceEx(
+    options = dict(
         backend=mmh.NvMatmulHeuristicsTarget["CUTLASS3"],
         flags=mmh.NvMatmulHeuristicsFlags.PERF_MODEL_BASED_AUTO_TUNING,
         gpu=mmh.NvMatmulHeuristicsNvidiaGpu[gpu],
         load_discovery_implicitly=True,
     )
+    if LEGACY:
+        return mmh.NvMatmulHeuristicsInterfaceEx(**options)
+    return mmh.NvMatmulHeuristicsInterface(precision="HSS", **options)
 
 
 def problem(interface, m, n, k):
-    return interface.makeNvMatmulHeuristicsProblem(
-        m, n, k, mmh.NvMatmulHeuristicsMatmulLayout["NN_ROW_MAJOR"]
-    )
+    layout = mmh.NvMatmulHeuristicsMatmulLayout["NN_ROW_MAJOR"]
+    if LEGACY:
+        return interface.makeNvMatmulHeuristicsProblem(m, n, k, layout)
+    return interface.makeNvMatmulHeuristicsProblem((m, n, k), layout)
 
 
 @pytest.mark.parametrize("gpu", ["H100_SXM", "B200"])
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66de5f987a01..87cf06a4bafd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12676,7 +12676,9 @@ self: super: with self; {
     callPackage ../development/python-modules/nvidia-cutlass-dsl-libs-base
       { };
 
-  nvidia-cutlass-operators = callPackage ../development/python-modules/nvidia-cutlass-operators { };
+  nvidia-cutlass-operators = callPackage ../development/python-modules/nvidia-cutlass-operators {
+    nvidia-matmul-heuristics = self.nvidia-matmul-heuristics.override { withLegacyVersion = true; };
+  };
 
   nvidia-dali = callPackage ../development/python-modules/nvidia-dali { };
 
