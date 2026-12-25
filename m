From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] python3Packages.transformers: 5.22.1 -> 5.27.1
Date: Fri, 25 Dec 2026 17:39:07 +0000
Message-ID: <607317.patch.feb32497de6d@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/feb32497de6ddf7a7cf71d0ba305a1fccbe78d5b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173907.lCovr4rdsgA5Zn6HPQ7Tc-P1HYJQQiGcsf34Zl3ydJA@z>

Diff: https://github.com/huggingface/transformers/compare/v5.22.1...v5.27.1

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.27.1

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/transformers/default.nix   | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 915be79b15fe..db21bd255156 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -8,12 +8,14 @@
 
   # dependencies
   huggingface-hub,
+  kernels,
   numpy,
   packaging,
   pyyaml,
   regex,
   safetensors,
-  tokenizers,
+  # tokenizers 1.x compatibility: https://github.com/huggingface/transformers/pull/49764
+  tokenizers_0,
   tqdm,
   typer,
 
@@ -44,8 +46,6 @@
   optuna,
   # ray
   ray,
-  # kernels
-  kernels,
   # serving
   openai,
   pydantic,
@@ -54,11 +54,9 @@
   starlette,
   rich,
   # audio
-  librosa,
-  # pyctcdecode,
-  phonemizer,
-  # kenlm,
   torchaudio,
+  soundfile,
+  soxr,
   # vision
   pillow,
   # timm
@@ -92,26 +90,27 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.22.1";
+  version = "5.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mAo8RhoEWOkCI7XD5LDdN8fiptAN2ljWwd1RR6MGLyo=";
+    hash = "sha256-UB1IoESLyk5y36ghjG7jCWLvs5k/7rlIybh6XYPB/88=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     huggingface-hub
+    kernels
     numpy
     packaging
     pyyaml
     regex
     safetensors
-    tokenizers
+    tokenizers_0
     tqdm
     typer
   ];
@@ -130,6 +129,7 @@ buildPythonPackage (finalAttrs: {
     torch = [
       torch
       accelerate
+      kernels
     ];
     accelerate = [ accelerate ];
     retrieval = [
@@ -159,9 +159,8 @@ buildPythonPackage (finalAttrs: {
     ++ self.torch;
     audio = [
       torchaudio
-      librosa
-      # pyctcdecode
-      phonemizer
+      soundfile
+      soxr
     ];
     vision = [
       torchvision
