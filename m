From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensordict: 0.15.7 -> 0.17.0
Date: Sat, 26 Dec 2026 13:22:25 +0000
Message-ID: <607634.patch.204744df9ff9@nixpkgs.nixlore.dev>
In-Reply-To: <607634@nixpkgs.nixlore.dev>
References: <607634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607634/commits/204744df9ff9c6b84644906fb8166723d06607fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.7...v0.17.0

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.17.0
---
 .../python-modules/tensordict/default.nix     | 36 +++++++++++++------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index dafaa5b91ea3..bda1fdbc1fdc 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -15,7 +15,6 @@
   # dependencies
   cloudpickle,
   numpy,
-  pyvers,
   torch,
 
   # tests
@@ -25,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.7";
+  version = "0.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-btMoRcELxGwLCpYn1VFlSx1mitvQxUiOf5YFqlfsoyo=";
+    hash = "sha256-4OFPdxiFhmissu3pk/HjfJ9DQO618i3+P+0FYH3OKtg=";
   };
 
   build-system = [
@@ -49,7 +48,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     cloudpickle
     numpy
-    pyvers
     torch
   ];
 
@@ -65,10 +63,18 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Hangs forever
-    "test/distributed/test_distributed.py"
-  ];
+  disabledTestPaths =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # Hangs forever
+      "test/distributed/test_distributed.py"
+
+      # Requires loopback networking unavailable in the sandbox
+      "test/tensordict/test_packed.py::TestUnsupported::test_raises["
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # RuntimeError: Failed to initialize cpuinfo!
+      "test/tensordict/test_packed.py::TestStates::test_device"
+    ];
 
   disabledTests = [
     # Tests upstream's CI installer script (.github/scripts/install_ci_tool.sh), irrelevant here
@@ -79,12 +85,11 @@ buildPythonPackage (finalAttrs: {
 
     # hangs forever on some CPUs
     "test_map_iter_interrupt_early"
-
-    # AssertionError: assert 'a string!' == 'a metadata!'
-    "test_save_load_memmap"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # RuntimeError: Failed to initialize cpuinfo!
+    "test_apply_keeps_lock[half"
+    "test_apply_locked_reads[half"
     "test_apply_none_buffer[half"
     "test_apply_none_buffer_and_nested_other[half"
     "test_apply_none_buffer_and_other[half"
@@ -94,7 +99,12 @@ buildPythonPackage (finalAttrs: {
     "test_cast_to"
     "test_casts"
     "test_dtype_shorthand_cast_filter"
+    "test_half_precision[torch.float16]"
+    "test_has_typed_tensordict_lazy_stack_stacks"
     "test_load_state_dict_not_a_leaf_order["
+    "test_method[float16-batch]"
+    "test_method[half-batch]"
+    "test_per_row_in_half_precision[torch.float16]"
     "test_td_params_cast"
     "test_to_dtype_cast_filter"
   ]
@@ -105,6 +115,10 @@ buildPythonPackage (finalAttrs: {
     "test_map_exception"
     "test_map"
     "test_multiprocessing"
+
+    # test_packed.py segfaults because MPS does not support pin_memory
+    # https://github.com/pytorch/pytorch/issues/86060
+    "test_method[pin_memory-"
   ];
 
   meta = {
