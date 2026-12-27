From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: 0.35.0 -> 0.36.0
Date: Sun, 27 Dec 2026 23:57:39 +0000
Message-ID: <608277.patch.5479be0bbf06@nixpkgs.nixlore.dev>
In-Reply-To: <608277@nixpkgs.nixlore.dev>
References: <608277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608277/commits/5479be0bbf06ef0b0c1ecf189dcce1ba822a665f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.35.0...v0.36.0

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.36.0
---
 .../vllm/0003-propagate-pythonpath.patch      |  2 +-
 .../python-modules/vllm/default.nix           | 22 ++++++++++++-------
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
index afafe28c0287..08cf3a6cd795 100644
--- a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
+++ b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
@@ -2,7 +2,7 @@ diff --git a/vllm/model_executor/models/registry.py b/vllm/model_executor/models
 index a2de597c8..4c2410209 100644
 --- a/vllm/model_executor/models/registry.py
 +++ b/vllm/model_executor/models/registry.py
-@@ -1121,7 +1121,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
+@@ -1742,7 +1742,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
          # cannot use `sys.executable __file__` here because the script
          # contains relative imports
          returned = subprocess.run(
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 923be70d603c..9c62df17a4d9 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -54,6 +54,7 @@
   kaldi-native-fbank,
   llguidance,
   mcp,
+  meteorjson,
   mistral-common,
   model-hosting-container-standards,
   msgspec,
@@ -89,6 +90,7 @@
   torchaudio,
   torchvision,
   transformers,
+  urllib3,
   uvicorn,
   xgrammar,
   # linux-only
@@ -165,8 +167,8 @@ let
   deepgemm = fetchFromGitHub {
     owner = "vllm-project";
     repo = "DeepGEMM";
-    rev = "44cba7d28066182852005c59052f035ebc18e211";
-    hash = "sha256-vqxMwJbqNO8SZ3kKVziA/bWPZuAmAORrVY+Rgs5IF/4=";
+    rev = "462baad06ad20b42a4b59d2f79959e5b11a08aa3";
+    hash = "sha256-k5hpvWev/CdP6r1rUd+DG+jGfQ0ssYLJpFTHwwIY5nA=";
     fetchSubmodules = true;
   };
 
@@ -260,8 +262,8 @@ let
       name = "flash-attention-source";
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "1b32c5caf71f5183248bdeda0855d4669b1d8744";
-      hash = "sha256-4vKcxED6DMN3/pPfy8kS4o6B3/Gi/VHmhaV0l0vjK+U=";
+      rev = "cb32b88131573a3d10784b851e583f3d8d47d406";
+      hash = "sha256-nDvQFT7eM5Gzhf9pYrKwVMtFyP2rIAprJCQkWJmT1PE=";
     };
 
     patches = [
@@ -335,7 +337,7 @@ let
     else
       onednn.src;
 
-  # https://github.com/pytorch/pytorch/blob/v2.9.1/torch/utils/cpp_extension.py#L2407-L2410
+  # https://github.com/pytorch/pytorch/blob/v2.15.0/torch/utils/cpp_extension.py#L2761-L2764
   supportedTorchCudaCapabilities =
     let
       real = [
@@ -360,6 +362,8 @@ let
         "10.0a"
         "10.3"
         "10.3a"
+        "10.7"
+        "10.7a"
         "11.0"
         "11.0a"
         "12.0"
@@ -463,14 +467,14 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.35.0";
+  version = "0.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VtjfmB451lefQE1ujpRIjBaFFwFDhjGMXGva6jF6US0=";
+    hash = "sha256-bEnujlCd2zo7pWM+cDkr5QJxYsIH4Z8zEdTtTn9XcyE=";
   };
 
   cargoRoot = "rust";
@@ -481,7 +485,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-1jOWcegpPbyxfx9gpaK92zAITIAd9NHPAj25p5BmUf4=";
+    hash = "sha256-thUvjPgKzfw4i3YgDEdzAJm4s6aOtxwpCu3lm0OKj7M=";
   };
 
   patches = [
@@ -652,6 +656,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     kaldi-native-fbank
     llguidance
     mcp
+    meteorjson
     mistral-common
     model-hosting-container-standards
     msgspec
@@ -690,6 +695,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     torchaudio
     torchvision
     transformers
+    urllib3
     uvicorn
     xgrammar
   ]
