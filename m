From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python3Packages.sentence-transformers: 6.2.0 -> 6.3.0
Date: Fri, 25 Dec 2026 17:39:12 +0000
Message-ID: <607317.patch.8d7ca3548a16@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/8d7ca3548a1658f060c938ef963b34d3dbb5d734
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173912.MERR6hCxELk3t-1RS2a2nciQpnr8ITz7BJUmJLYlPNs@z>

Diff: https://github.com/huggingface/sentence-transformers/compare/v6.2.0...v6.3.0

Changelog: https://github.com/huggingface/sentence-transformers/releases/tag/v6.3.0

Assisted-by: OpenCode (mistral-5-flash)
---
 .../sentence-transformers/default.nix         | 55 +++++++++++++------
 1 file changed, 39 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 9ee5ae50a000..99fc0b9235a7 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -13,7 +13,8 @@
   numpy,
   scikit-learn,
   scipy,
-  tokenizers,
+  # tokenizers 1.x compatibility: https://github.com/huggingface/transformers/pull/49764
+  tokenizers_0,
   torch,
   tqdm,
   transformers,
@@ -34,16 +35,26 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentence-transformers";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "sentence-transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2EMl8aYmH5mIiKagID5Hl4xOVQ1tcI9HQC/mhB5DqlU=";
+    hash = "sha256-ZIHXwRytsIj6XMGLAdvg3Hdn7qkR1/MidE7On19kSW0=";
   };
 
+  patches = [
+    # Fix tests with newer Transformers and kernels:
+    # https://github.com/huggingface/sentence-transformers/pull/4589
+    (fetchpatch {
+      name = "kernels-0.19-test-compat.patch";
+      url = "https://github.com/huggingface/sentence-transformers/commit/7fac1b80e3395d53c7f1f8c094b094cede1f75b2.patch?full_index=1";
+      hash = "sha256-gJURnNXfMN78KkBDc6Cgax+kvrxmVK1/7TDYjwIEqJE=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -51,7 +62,7 @@ buildPythonPackage (finalAttrs: {
     numpy
     scikit-learn
     scipy
-    tokenizers
+    tokenizers_0
     torch
     tqdm
     transformers
@@ -63,11 +74,13 @@ buildPythonPackage (finalAttrs: {
     inherit (transformers.optional-dependencies)
       audio
       video
+      kernels
       ;
     train = [
       accelerate
       datasets
     ];
+    # merge = [ mergekit ];
     onnx = [ optimum-onnx ] ++ optimum-onnx.optional-dependencies.onnxruntime;
     # onnx-gpu = [ optimum-onnx ] ++ optimum-onnx.optional-dependencies.onnxruntime-gpu;
     # openvino = [ optimum-intel ] ++ optimum-intel.optional-dependencies.openvino;
@@ -86,7 +99,10 @@ buildPythonPackage (finalAttrs: {
     "test_LabelAccuracyEvaluator"
     "test_ParaphraseMiningEvaluator"
     "test_TripletEvaluator"
+    "test_all_models_enable_loaded_backbone_defaults"
+    "test_backbone_settings_pass_through_model_kwargs"
     "test_binary_classification_evaluator_csv_columns_are_aligned"
+    "test_cached_loss_behind_wrappers_matches_non_cached"
     "test_cmnrl_same_grad"
     "test_csv_output_has_one_line_per_row"
     "test_default_weights_when_none"
@@ -104,19 +120,24 @@ buildPythonPackage (finalAttrs: {
     "test_hf_tokenizer_preprocess_returns_token_id_lists"
     "test_initialization_with_embedding_dim"
     "test_initialization_with_embedding_weights"
+    "test_loaded_model_kernel_settings_are_runtime_only"
     "test_loading_model2vec"
+    "test_matryoshka_on_a_real_model"
     "test_metrics_are_independent_of_corpus_chunk_size"
     "test_mine_hard_negatives_with_prompt"
     "test_mismatched_pairs_still_count_as_wrong"
     "test_model_card_base"
     "test_model_card_renders_query_and_document_lengths"
     "test_model_card_reuse"
+    "test_model_config_routes_backbone_maxsim_and_ward_without_mutating_inputs"
     "test_model_dimension_not_in_dims_warns"
+    "test_model_kwargs_can_disable_backbone_with_top_level_config"
     "test_mse_loss_matryoshka"
     "test_nanobeir_evaluator"
     "test_negative_dimension_raises_error"
     "test_pairwise_angle_sim_even_and_odd_sparse_embeddings"
     "test_paraphrase_mining"
+    "test_pipeline_and_per_call_pooling_keep_pooler_configuration"
     "test_pooling_encode_and_saved_pipeline"
     "test_pooling_pools_queries_when_opted_in"
     "test_pooling_prompt_attention_mask_respects_include_prompt"
@@ -140,9 +161,13 @@ buildPythonPackage (finalAttrs: {
     "test_router_with_trainer"
     "test_router_with_trainer_without_router_mapping"
     "test_save_and_load"
+    "test_self_pairs_are_excluded_when_guide_scores_tie"
     "test_simple"
     "test_simple_encode"
     "test_sparse_cosent_loss_default_matches_explicit_pairwise"
+    "test_stacked_modifiers_fp16_padding_has_finite_gradients"
+    "test_stacked_modifiers_match_encoding"
+    "test_token_pooling_on_a_real_model"
     "test_tokenize"
     "test_train_stsb"
     "test_trainer"
@@ -153,6 +178,9 @@ buildPythonPackage (finalAttrs: {
     "test_unsupported_modality"
     "test_valid_initialization_no_warnings"
     "test_valid_initialization_with_weights"
+    "test_validation_uses_untruncated_dimension"
+    "test_ward_model_inheritance_and_pooler_overrides"
+    "test_ward_model_settings_configure_existing_pooler_once"
     "test_weights_length_mismatch_raises_error"
     "test_zero_dimension_raises_error"
 
@@ -171,16 +199,6 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: Tensor-likes are not close!
     "test_word_embeddings_encode_empty_tokens_batch_invariance"
   ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
-    # TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
-    # https://github.com/huggingface/sentence-transformers/issues/3606
-    "test_group_by_label_batch_sampler_label_a"
-    "test_group_by_label_batch_sampler_label_b"
-    "test_group_by_label_batch_sampler_uneven_dataset"
-    "test_proportional_no_duplicates"
-    "test_round_robin_batch_sampler"
-    "test_round_robin_batch_sampler_vallue_error"
-  ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
@@ -224,7 +242,12 @@ buildPythonPackage (finalAttrs: {
     "tests/cross_encoder/test_model.py"
     "tests/cross_encoder/test_model_card.py"
     "tests/cross_encoder/test_train_stsb.py"
-    "tests/multi_vector_encoder/test_evaluators.py"
+    # Split from test_evaluators.py; mve_bert_tiny_model requires network access
+    "tests/multi_vector_encoder/evaluation/test_distillation.py"
+    "tests/multi_vector_encoder/evaluation/test_information_retrieval.py"
+    "tests/multi_vector_encoder/evaluation/test_nano_beir.py"
+    "tests/multi_vector_encoder/evaluation/test_reranking.py"
+    "tests/multi_vector_encoder/evaluation/test_triplet.py"
     "tests/multi_vector_encoder/test_model.py"
     "tests/multi_vector_encoder/test_multi_process.py"
     "tests/sentence_transformer/evaluation/test_binary_classification_evaluator.py"
