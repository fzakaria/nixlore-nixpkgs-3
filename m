From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.qiskit-aqua: disable slow tests
Date: Wed, 29 Jan 2020 14:20:15 +0000
Message-ID: <78772.patch.cb2e60f69e5c@nixpkgs.nixlore.dev>
In-Reply-To: <78772@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772/commits/cb2e60f69e5cbc48d6fe536aec970ef6d811272a
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arbitrarily disable any tests > 10s on my machine to lighten the build
load (both for borg CI & Hydra builds). All disabled slow tests pass
locally.
---
 .../python-modules/qiskit-aqua/default.nix    | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
index 98c3e2457c13..ee01a5c4cb56 100644
--- a/pkgs/development/python-modules/qiskit-aqua/default.nix
+++ b/pkgs/development/python-modules/qiskit-aqua/default.nix
@@ -85,27 +85,41 @@ buildPythonPackage rec {
     "--ignore=test/chemistry/test_qeom_vqe.py"
     "--ignore=test/chemistry/test_vqe_uccsd_adapt.py"
 
-    # following tend to be slow tests, all pass
-    "--ignore-glob=*vqc.py"
-    "--ignore-glob=*hhl.py"
-    "--ignore-glob=*qgan.py"
+    # Following tend to be slow tests, all pass
+    "--ignore=test/aqua/test_vqc.py"
+    "--ignore=test/aqua/test_hhl.py"
+    "--ignore=test/aqua/test_qgan.py"
+    "--ignore=test/aqua/test_mcr.py"
+    "--ignore=test/aqua/test_mcu1.py"
+    "--ignore=test/aqua/test_vqe.py"
   ];
   disabledTests = [
     # Disabled due to missing pyscf
     "test_validate" # test/chemistry/test_inputparser.py
 
-    # Disabling slow tests > 1 min
-    "test_qsvm_multiclass_error_correcting_code"
-    "test_vqe_qasm"
-    "test_qgan_training"
-    "test_qgan_training_run_algo_numpy"
-    "test_shor_factoring_0"
-    "test_lookup_rotation_4"
-    "test_lookup_rotation_neg_4"
-    "test_mcrz_11"
+    # Disabling slow tests > 10 seconds
+    "test_clique_vqe"
+    "test_delta_3_qasm"
+    "test_evaluate_qasm_mode"
     "test_evolve_1_suzuki"
+    "test_exact_cover_vqe"
+    "test_exchangedata"
+    "test_expected_value_0_statevector"
+    "test_expected_value_1_qasm"
+    "test_expected_value_2_statevector"
+    "test_graph_partition_vqe"
+    "test_lookup_rotation"
     "test_mct_with_dirty_ancillae_15"
+    "test_mcrz_11"
+    "test_measurement_error_mitigation_auto_refresh"
+    "test_qgan_training"
+    "test_qsvm_multiclass"
+    "test_shor_factoring_0"
+    "test_vertex_cover_vqe"
     "test_vqc_with_raw_feature_vector_on_wine"
+    "test_vqe_2_iqpe"
+    "test_vqe_qasm"
+    "test_wikipedia"
   ];
 
   meta = with lib; {
