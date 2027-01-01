From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ultralytics: 8.4.51 -> 8.4.271
Date: Fri, 01 Jan 2027 00:24:01 +0000
Message-ID: <609992.patch.7152ace1e46a@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992/commits/7152ace1e46a39a531888ae5664600f7cc763923
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ultralytics/ultralytics/compare/v8.4.51...v8.4.271

Changelog: https://github.com/ultralytics/ultralytics/releases/tag/v8.4.271

Assisted-by: Antigravity (Gemini Neon)
---
 .../python-modules/ultralytics/default.nix    | 63 ++++++++-----------
 1 file changed, 27 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 35ddc003b47e..cbe48bc61e97 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -3,30 +3,24 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
 
   # dependencies
-  lap,
-  matplotlib,
+  numpy,
+  nvidia-ml-py,
   opencv-python,
-  pandas,
   pillow,
-  polars,
   psutil,
-  py-cpuinfo,
-  pyyaml,
   requests,
-  scipy,
-  seaborn,
   torch,
   torchvision,
-  tqdm,
+  ultralytics-platform,
   ultralytics-thop,
 
   # tests
-  aiohttp,
   onnx,
   onnxruntime,
   pytestCheckHook,
@@ -34,50 +28,38 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ultralytics";
-  version = "8.4.51";
+  version = "8.4.271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "ultralytics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vaedx45NlFi2RbrQj16M0bAWuSz+ZlVL8Ivykp54mQU=";
+    hash = "sha256-UonRFfaaGqu9kOwJO7VvvKQvdR2/ec2iOAnP0PIODoI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail '"setuptools>=70.0.0,<=82.0.1"' '"setuptools"'
-  '';
-
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "numpy"
-  ];
-
   dependencies = [
-    lap
-    matplotlib
+    numpy
     opencv-python
-    pandas
     pillow
-    polars
     psutil
-    py-cpuinfo
-    pyyaml
     requests
-    scipy
-    scipy
-    seaborn
     torch
     torchvision
-    tqdm
     ultralytics-thop
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    nvidia-ml-py
+  ]
+  ++ lib.optionals (pythonAtLeast "3.11") [
+    ultralytics-platform
   ];
 
   pythonImportsCheck = [ "ultralytics" ];
 
   nativeCheckInputs = [
-    aiohttp
     onnx
     onnxruntime
     pytestCheckHook
@@ -90,29 +72,38 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # also remove the individual tests that require internet
-    "test_predict_gray_and_4ch"
     "test_all_model_yamls"
+    "test_autobackend_memory_format"
+    "test_build_yolo_dataset_hyp_isolated"
     "test_data_annotator"
     "test_data_utils"
+    "test_grayscale"
     "test_labels_and_crops"
     "test_model_embeddings"
     "test_model_methods"
+    "test_multichannel"
+    "test_ocr"
     "test_predict_callback_and_setup"
-    "test_predict_grey_and_4ch"
+    "test_predict_classes_with_max_det"
+    "test_predict_csv_multi_row"
+    "test_predict_csv_single_row"
+    "test_predict_gray_and_4ch"
     "test_predict_img"
+    "test_predict_ndarray_channels"
     "test_predict_txt"
     "test_predict_visualize"
+    "test_preprocess_values"
+    "test_restricted_load_threaded"
     "test_results"
+    "test_semantic_polygon_data"
+    "test_tiled_prediction_single_window"
     "test_train_pretrained"
     "test_train_scratch"
     "test_utils_torchutils"
     "test_val"
     "test_workflow"
-    "test_yolo_world"
     "test_yolov10"
     "test_yoloe"
-    "test_multichannel"
-    "test_grayscale"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fatal Python error: Aborted
