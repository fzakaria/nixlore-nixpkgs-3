From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ultralytics: 8.4.51 -> 8.4.271
Date: Fri, 01 Jan 2027 00:23:59 +0000
Message-ID: <609992.patch.382fb629fcd2@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992/commits/382fb629fcd2001c95e6e53f9650b6cb85c82a12
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ultralytics/ultralytics/compare/v8.4.51...v8.4.271

Changelog: https://github.com/ultralytics/ultralytics/releases/tag/v8.4.271

Assisted-by: Antigravity (Gemini Neon)
---
 .../python-modules/ultralytics/default.nix    | 44 ++++++-------------
 1 file changed, 13 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 35ddc003b47e..e76a6ef9702d 100644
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
