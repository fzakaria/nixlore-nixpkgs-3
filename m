From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] python3Packages: migrate legacy consumers to tokenizers_0
Date: Fri, 25 Dec 2026 17:39:17 +0000
Message-ID: <607317.patch.683dc8d9a21e@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/683dc8d9a21eaa4d7d53c28e8d5a21c4133c8086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173917.gUQfM-3Ky_CbjfX3SkZnkLnWKUknXAdF5a07B8cAS5M@z>

Keep consumers on the Tokenizers 0.x API while the default package moves to 1.x.

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/ai/aider-chat/package.nix               |  2 +-
 pkgs/by-name/co/comfyui/package.nix                  |  2 +-
 pkgs/by-name/im/immich-ml/package.nix                |  2 +-
 pkgs/by-name/ta/tabbyapi/package.nix                 |  2 +-
 pkgs/by-name/un/unstructured-api/package.nix         |  2 +-
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix   |  2 +-
 pkgs/development/python-modules/chromadb/default.nix |  4 ++--
 pkgs/development/python-modules/cohere/default.nix   |  4 ++--
 pkgs/development/python-modules/crawl4ai/default.nix |  6 +++---
 pkgs/development/python-modules/crewai/default.nix   |  4 ++--
 .../python-modules/curated-transformers/default.nix  |  4 ++--
 .../development/python-modules/exllamav3/default.nix |  4 ++--
 .../development/python-modules/fastembed/default.nix |  4 ++--
 .../python-modules/faster-whisper/default.nix        |  4 ++--
 pkgs/development/python-modules/guidance/default.nix |  4 ++--
 .../python-modules/langchain-huggingface/default.nix |  4 ++--
 .../python-modules/langchain-mistralai/default.nix   |  4 ++--
 pkgs/development/python-modules/litellm/default.nix  |  4 ++--
 pkgs/development/python-modules/mflux/default.nix    |  4 ++--
 .../python-modules/pocket-tts/default.nix            |  4 ++--
 .../python-modules/pyopenjtalk-plus/default.nix      |  4 ++--
 .../python-modules/pytorch-tokenizers/default.nix    |  4 ++--
 .../development/python-modules/shinychat/default.nix |  4 ++--
 .../development/python-modules/sudachipy/default.nix |  4 ++--
 .../python-modules/torchtitan/default.nix            |  4 ++--
 pkgs/development/python-modules/transformers/4.nix   | 12 ++++++++----
 .../python-modules/unclecode-litellm/default.nix     |  4 ++--
 .../python-modules/youtokentome/default.nix          |  1 -
 28 files changed, 55 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 1431405aaf55..3daba8f56d87 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -122,7 +122,7 @@ let
       soundfile
       soupsieve
       tiktoken
-      tokenizers
+      tokenizers_0
       tqdm
       tree-sitter
       tree-sitter-language-pack
diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 387743acae9e..c9035ddea5bf 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -50,7 +50,7 @@ let
       simpleeval
       spandrel
       sqlalchemy
-      tokenizers
+      tokenizers_0
       torch
       torchsde
       torchvision
diff --git a/pkgs/by-name/im/immich-ml/package.nix b/pkgs/by-name/im/immich-ml/package.nix
index 136a78c43d56..310836f451e0 100644
--- a/pkgs/by-name/im/immich-ml/package.nix
+++ b/pkgs/by-name/im/immich-ml/package.nix
@@ -57,7 +57,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       pydantic-settings
       python-multipart
       rich
-      tokenizers
+      tokenizers_0
       uvicorn
       rapidocr
 
diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index f2641121b9df..3fc0dd735a94 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication {
       loguru
       sse-starlette
       packaging
-      tokenizers
+      tokenizers_0
       numpy
       aiofiles
       aiohttp
diff --git a/pkgs/by-name/un/unstructured-api/package.nix b/pkgs/by-name/un/unstructured-api/package.nix
index e42d3118f47a..85365281a06f 100644
--- a/pkgs/by-name/un/unstructured-api/package.nix
+++ b/pkgs/by-name/un/unstructured-api/package.nix
@@ -122,7 +122,7 @@ let
       starlette
       sympy
       timm
-      tokenizers
+      tokenizers_0
       torch
       torchvision
       tqdm
diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index ab715f6c1b90..eae65321eff1 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -48,7 +48,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ++ onnx-asr.optional-dependencies.hub;
     qwen3_asr = [
       onnxruntime
-      tokenizers
+      tokenizers_0
     ];
     hass = [ aiohttp ];
     zeroconf = [
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 3597186ad0b4..383d19ae30b0 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -37,7 +37,7 @@
   pyyaml,
   rich,
   tenacity,
-  tokenizers,
+  tokenizers_0,
   tqdm,
   typer,
   typing-extensions,
@@ -153,7 +153,7 @@ buildPythonPackage (finalAttrs: {
     pyyaml
     rich
     tenacity
-    tokenizers
+    tokenizers_0
     tqdm
     typer
     typing-extensions
diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index 0c4888a71c6f..9a0e0b0f5f1d 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -12,7 +12,7 @@
   pydantic,
   pydantic-core,
   requests,
-  tokenizers,
+  tokenizers_0,
   types-requests,
   typing-extensions,
 
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     pydantic
     pydantic-core
     requests
-    tokenizers
+    tokenizers_0
     types-requests
     typing-extensions
   ];
diff --git a/pkgs/development/python-modules/crawl4ai/default.nix b/pkgs/development/python-modules/crawl4ai/default.nix
index b7694f94e335..c7856d3f40b7 100644
--- a/pkgs/development/python-modules/crawl4ai/default.nix
+++ b/pkgs/development/python-modules/crawl4ai/default.nix
@@ -42,7 +42,7 @@
   setuptools,
   shapely,
   snowballstemmer,
-  tokenizers,
+  tokenizers_0,
   torch,
   transformers,
   unclecode-litellm,
@@ -118,7 +118,7 @@ buildPythonPackage (finalAttrs: {
       scikit-learn
       selenium
       sentence-transformers
-      tokenizers
+      tokenizers_0
       torch
       transformers
     ];
@@ -137,7 +137,7 @@ buildPythonPackage (finalAttrs: {
     ];
     transformer = [
       sentence-transformers
-      tokenizers
+      tokenizers_0
       transformers
     ];
   };
diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 7dc373456c5b..8edc61f4ef30 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -35,7 +35,7 @@
   pyyaml,
   qdrant-client,
   regex,
-  tokenizers,
+  tokenizers_0,
   tomli,
   tomli-w,
 
@@ -134,7 +134,7 @@ buildPythonPackage (finalAttrs: {
     pyyaml
     qdrant-client
     regex
-    tokenizers
+    tokenizers_0
     tomli
     tomli-w
   ];
diff --git a/pkgs/development/python-modules/curated-transformers/default.nix b/pkgs/development/python-modules/curated-transformers/default.nix
index 4c09d4cff8d2..97256af4026f 100644
--- a/pkgs/development/python-modules/curated-transformers/default.nix
+++ b/pkgs/development/python-modules/curated-transformers/default.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   huggingface-hub,
   setuptools,
-  tokenizers,
+  tokenizers_0,
   torch,
 }:
 
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     catalogue
     curated-tokenizers
     huggingface-hub
-    tokenizers
+    tokenizers_0
     torch
   ];
 
diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index 63f5abdd3f20..394a2a42098d 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -17,7 +17,7 @@
   pyyaml,
   rich,
   safetensors,
-  tokenizers,
+  tokenizers_0,
   torch,
   typing-extensions,
 }:
@@ -88,7 +88,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     pyyaml
     rich
     safetensors
-    tokenizers
+    tokenizers_0
     torch
     typing-extensions
   ];
diff --git a/pkgs/development/python-modules/fastembed/default.nix b/pkgs/development/python-modules/fastembed/default.nix
index 7e9d45157cb4..056c7bfbf830 100644
--- a/pkgs/development/python-modules/fastembed/default.nix
+++ b/pkgs/development/python-modules/fastembed/default.nix
@@ -17,7 +17,7 @@
   pystemmer,
   requests,
   snowballstemmer,
-  tokenizers,
+  tokenizers_0,
   tqdm,
 }:
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     pystemmer
     requests
     snowballstemmer
-    tokenizers
+    tokenizers_0
     tqdm
   ];
 
diff --git a/pkgs/development/python-modules/faster-whisper/default.nix b/pkgs/development/python-modules/faster-whisper/default.nix
index a599e1df61ec..ddf53d3602c7 100644
--- a/pkgs/development/python-modules/faster-whisper/default.nix
+++ b/pkgs/development/python-modules/faster-whisper/default.nix
@@ -12,7 +12,7 @@
   ctranslate2,
   huggingface-hub,
   onnxruntime,
-  tokenizers,
+  tokenizers_0,
 
   # tests
   pytestCheckHook,
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     ctranslate2
     huggingface-hub
     onnxruntime
-    tokenizers
+    tokenizers_0
   ];
 
   pythonImportsCheck = [ "faster_whisper" ];
diff --git a/pkgs/development/python-modules/guidance/default.nix b/pkgs/development/python-modules/guidance/default.nix
index a99061b9104c..30abecbe7841 100644
--- a/pkgs/development/python-modules/guidance/default.nix
+++ b/pkgs/development/python-modules/guidance/default.nix
@@ -23,7 +23,7 @@
   huggingface-hub,
   jsonschema,
   pytestCheckHook,
-  tokenizers,
+  tokenizers_0,
   torch,
   writableTmpDirAsHomeHook,
 }:
@@ -71,7 +71,7 @@ buildPythonPackage (finalAttrs: {
     huggingface-hub
     jsonschema
     pytestCheckHook
-    tokenizers
+    tokenizers_0
     torch
     writableTmpDirAsHomeHook
   ];
diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index 7f4f79c35818..fda06d6994d4 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -10,7 +10,7 @@
   huggingface-hub,
   langchain-core,
   sentence-transformers,
-  tokenizers,
+  tokenizers_0,
   transformers,
 
   # tests
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     huggingface-hub
     langchain-core
     sentence-transformers
-    tokenizers
+    tokenizers_0
     transformers
   ];
 
diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index 9836466e00a3..4e5c0ede9960 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -8,7 +8,7 @@
 
   # dependencies
   langchain-core,
-  tokenizers,
+  tokenizers_0,
   httpx,
   httpx-sse,
   pydantic,
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     langchain-core
-    tokenizers
+    tokenizers_0
     httpx
     httpx-sse
     pydantic
diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 23786f06a084..68e2752ba703 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -80,7 +80,7 @@
   soundfile,
   sqlalchemy,
   tiktoken,
-  tokenizers,
+  tokenizers_0,
   tomlkit,
   typing-extensions,
   tzdata,
@@ -158,7 +158,7 @@ buildPythonPackage (finalAttrs: {
     python-dotenv
     pyyaml
     tiktoken
-    tokenizers
+    tokenizers_0
     typing-extensions
   ]
   ++ httpx.optional-dependencies.http2;
diff --git a/pkgs/development/python-modules/mflux/default.nix b/pkgs/development/python-modules/mflux/default.nix
index 81fe18f42b67..52b034497b39 100644
--- a/pkgs/development/python-modules/mflux/default.nix
+++ b/pkgs/development/python-modules/mflux/default.nix
@@ -27,7 +27,7 @@
   requests,
   safetensors,
   sentencepiece,
-  tokenizers,
+  tokenizers_0,
   toml,
   torch,
   tqdm,
@@ -89,7 +89,7 @@ buildPythonPackage (finalAttrs: {
     requests
     safetensors
     sentencepiece
-    tokenizers
+    tokenizers_0
     toml
     torch
     tqdm
diff --git a/pkgs/development/python-modules/pocket-tts/default.nix b/pkgs/development/python-modules/pocket-tts/default.nix
index e100e236de4c..066ff9c8791d 100644
--- a/pkgs/development/python-modules/pocket-tts/default.nix
+++ b/pkgs/development/python-modules/pocket-tts/default.nix
@@ -17,7 +17,7 @@
   safetensors,
   scipy,
   sentencepiece,
-  tokenizers,
+  tokenizers_0,
   torch,
   typer,
   typing-extensions,
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
     safetensors
     scipy
     sentencepiece
-    tokenizers
+    tokenizers_0
     torch
     typer
     typing-extensions
diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
index d9f224d0acb6..bfe09ae7ecf1 100644
--- a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
@@ -16,7 +16,7 @@
   typing-extensions,
   pytestCheckHook,
   onnxruntime,
-  tokenizers,
+  tokenizers_0,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pyopenjtalk-plus";
@@ -76,7 +76,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     onnxruntime
-    tokenizers
+    tokenizers_0
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
index aac4b63bbea2..1a0704c5cd11 100644
--- a/pkgs/development/python-modules/pytorch-tokenizers/default.nix
+++ b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
@@ -12,7 +12,7 @@
   # dependencies
   sentencepiece,
   tiktoken,
-  tokenizers,
+  tokenizers_0,
 
   # tests
   pytestCheckHook,
@@ -76,7 +76,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     sentencepiece
     tiktoken
-    tokenizers
+    tokenizers_0
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/shinychat/default.nix b/pkgs/development/python-modules/shinychat/default.nix
index d80ce48d543a..66cad779c7e6 100644
--- a/pkgs/development/python-modules/shinychat/default.nix
+++ b/pkgs/development/python-modules/shinychat/default.nix
@@ -18,7 +18,7 @@
   ollama,
   openai,
   pydantic,
-  tokenizers,
+  tokenizers_0,
 
   # tests
   pillow,
@@ -62,7 +62,7 @@ buildPythonPackage rec {
       ollama
       openai
       pydantic
-      tokenizers
+      tokenizers_0
     ];
   };
 
diff --git a/pkgs/development/python-modules/sudachipy/default.nix b/pkgs/development/python-modules/sudachipy/default.nix
index 3efd9a8fdf7e..6acbdf59839d 100644
--- a/pkgs/development/python-modules/sudachipy/default.nix
+++ b/pkgs/development/python-modules/sudachipy/default.nix
@@ -10,7 +10,7 @@
   setuptools-rust,
   pytestCheckHook,
   sudachidict-core,
-  tokenizers,
+  tokenizers_0,
   sudachipy,
 }:
 
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     sudachidict-core
-    tokenizers
+    tokenizers_0
   ];
 
   pythonImportsCheck = [ "sudachipy" ];
diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index 8cf3210e00d2..9666ee0f6b5c 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -18,7 +18,7 @@
   safetensors,
   spmd-types,
   tensorboard,
-  tokenizers,
+  tokenizers_0,
   torch,
   torch-checkpointing,
   torch-remat,
@@ -98,7 +98,7 @@ buildPythonPackage (finalAttrs: {
     safetensors
     spmd-types
     tensorboard
-    tokenizers
+    tokenizers_0
     torch
     torch-checkpointing
     torch-remat
diff --git a/pkgs/development/python-modules/transformers/4.nix b/pkgs/development/python-modules/transformers/4.nix
index 884971d8c209..0e47183d5624 100644
--- a/pkgs/development/python-modules/transformers/4.nix
+++ b/pkgs/development/python-modules/transformers/4.nix
@@ -15,7 +15,7 @@
   pyyaml,
   regex,
   requests,
-  tokenizers,
+  tokenizers_0,
   safetensors,
   tqdm,
 
@@ -79,12 +79,16 @@ buildPythonPackage (finalAttrs: {
     pyyaml
     regex
     requests
-    tokenizers
+    tokenizers_0
     safetensors
     tqdm
   ];
 
-  pythonRelaxDeps = [ "huggingface-hub" ];
+  # The legacy 0.x package tracks the latest 0.x release, beyond upstream's <=0.23.0 bound.
+  pythonRelaxDeps = [
+    "huggingface-hub"
+    "tokenizers"
+  ];
 
   optional-dependencies =
     let
@@ -140,7 +144,7 @@ buildPythonPackage (finalAttrs: {
       hf_xet = [
         hf-xet
       ];
-      tokenizers = [ tokenizers ];
+      tokenizers = [ tokenizers_0 ];
       ftfy = [ ftfy ];
       onnxruntime = [
         onnxruntime
diff --git a/pkgs/development/python-modules/unclecode-litellm/default.nix b/pkgs/development/python-modules/unclecode-litellm/default.nix
index 53375668b76a..d71ecd9ddeac 100644
--- a/pkgs/development/python-modules/unclecode-litellm/default.nix
+++ b/pkgs/development/python-modules/unclecode-litellm/default.nix
@@ -15,7 +15,7 @@
   python-dotenv,
   setuptools,
   tiktoken,
-  tokenizers,
+  tokenizers_0,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     pydantic
     python-dotenv
     tiktoken
-    tokenizers
+    tokenizers_0
   ];
 
   # tests require access network
diff --git a/pkgs/development/python-modules/youtokentome/default.nix b/pkgs/development/python-modules/youtokentome/default.nix
index e327a05b0e54..cc0f70be6d21 100644
--- a/pkgs/development/python-modules/youtokentome/default.nix
+++ b/pkgs/development/python-modules/youtokentome/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   setuptools,
   tabulate,
-  tokenizers,
 }:
 
 buildPythonPackage (finalAttrs: {
