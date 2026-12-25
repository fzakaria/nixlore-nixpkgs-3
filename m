From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] python3Packages.tokenizers: 0.23.3 -> 1.0.1
Date: Fri, 25 Dec 2026 17:39:06 +0000
Message-ID: <607317.patch.ebcf380dfe70@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/ebcf380dfe7085e52d5f24c0eb2eb95ac3b12e87
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173906.l8hZaDJCkZ98OFb3G0qmraw50rsJ8-p5V3A8l9wgSxg@z>

Diff: https://github.com/huggingface/tokenizers/compare/v0.23.3...v1.0.1

Changelog: https://github.com/huggingface/tokenizers/releases/tag/v1.0.1

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/tokenizers/default.nix     | 79 +++----------------
 1 file changed, 12 insertions(+), 67 deletions(-)

diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index d26cc246ad38..ec0462bc7354 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -5,28 +5,15 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # nativeBuildInputs
-  cargo,
-  pkg-config,
   rustPlatform,
-  rustc,
-  setuptools-rust,
-
-  # buildInputs
-  openssl,
-  oniguruma,
 
   # dependencies
   huggingface-hub,
 
   # tests
-  datasets,
   numpy,
-  pytest-asyncio,
   pytestCheckHook,
-  requests,
-  tiktoken,
-  writableTmpDirAsHomeHook,
+  torch,
 }:
 
 let
@@ -38,32 +25,27 @@ let
     };
 
   # The test suite downloads those files from the `hf-internal-testing/tokenizers-test-data`
-  # dataset. See https://github.com/huggingface/tokenizers/blob/main/bindings/python/tests/utils.py
+  # dataset. See https://github.com/huggingface/tokenizers/blob/main/bindings/python/Makefile
   test-data = linkFarm "tokenizers-test-data" (
     lib.mapAttrs fetchTestData {
       "albert-base-v1-tokenizer.json" = "sha256-biqj1cpMaEG8NqUCgXnLTWPBKZMfoY/OOP2zjOxNKsM=";
-      "bert-base-uncased-vocab.txt" = "sha256-B+ztN1zsFE0nyQAkHz4zlHjeyVj5L928VR8pXJkgOKM=";
       "bert-wiki.json" = "sha256-i533xC8J5CDMNxBjo+p6avIM8UOcui8RmGAmK0GmfBc=";
-      "big.txt" = "sha256-+gZsfUDw8gGsQUTmUqpiQw5YprOAXscGUPZ42lgE6Hs=";
-      "openai-gpt-merges.txt" = "sha256-Dqm1GuaVBzzYceA1j3AWMR1nGn/zlj42fVI2Ui8pRyU=";
-      "openai-gpt-vocab.json" = "sha256-/fSbGefeI2hSCR2gm4Sno81eew55kWN2z0X2uBJ7gHg=";
-      "roberta-base-merges.txt" = "sha256-HOFmR3PFDz4MyIQmGak+3EYkUltyixiKngvjO3cmrcU=";
-      "roberta-base-vocab.json" = "sha256-nn9jwtFdZmtS4h0lDS5RO4fJtxPPpph6gu2J5eblBlU=";
-      "small.txt" = "sha256-sE7qWm92PyCeBF5PYJDASlT7wkAOdmLtIegrGh2sQVc=";
+      "gpt2.json" = "sha256-hBTKuSTYubMwE/DSIcWGLzZe6b45xcK/ropanpcEeKY=";
+      "llama-3-tokenizer.json" = "sha256-duSHmbCZ1DNlvSTM2OzFrtrIMXGNp4BVLwOwputEEqo=";
       "tokenizer-wiki.json" = "sha256-ipY9d5DR5nxoO6kj7rItueZ9AO5wq9+Nzr6GuEIfIBI=";
     }
   );
 in
 buildPythonPackage (finalAttrs: {
   pname = "tokenizers";
-  version = "0.23.3";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "tokenizers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpEkYbELFqS1Jt3q0AxCAkmMO5uiCwkYS0ugicQz7Bc=";
+    hash = "sha256-UBsA6Is1UCh6/u3Y9DEY1u/N8BlQFLo5QfWp6LlGtm4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -73,23 +55,14 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-LODG+UHDXT5KeJpzytD+tZx5SHydfE8KqzEtwL0iy/o=";
+    hash = "sha256-sYCW6kImVdcyo+43cwly6BMDpOMuahre6tCuvzV94sw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bindings/python";
 
   nativeBuildInputs = [
-    cargo
-    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
-    rustc
-    setuptools-rust
-  ];
-
-  buildInputs = [
-    openssl
-    oniguruma
   ];
 
   dependencies = [
@@ -97,51 +70,23 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    datasets
     numpy
-    pytest-asyncio
     pytestCheckHook
-    requests
-    tiktoken
-    writableTmpDirAsHomeHook
+    torch
   ];
 
   postUnpack =
     # Add data files for tests, otherwise tests attempt network access
     ''
-      mkdir $sourceRoot/tests/data
-      ln -s ${test-data}/* $sourceRoot/tests/data/
-    '';
-
-  postPatch =
-    # Read the test data from the local `tests/data` directory populated in `postUnpack`
-    # rather than downloading it from the Hugging Face Hub
-    ''
-      substituteInPlace tests/utils.py \
-        --replace-fail \
-          'return hf_hub_download(repo_id=HF_TEST_REPO, filename=filename, repo_type="dataset")' \
-          'return os.path.join(DATA_PATH, filename)'
+      mkdir $sourceRoot/data
+      ln -s ${test-data}/* $sourceRoot/data/
     '';
 
   pythonImportsCheck = [ "tokenizers" ];
 
   disabledTests = [
-    # Downloads a dataset using the `datasets` module
-    "TestTrainFromIterators"
-
-    # Require downloading models from the Hugging Face Hub
-    "TestAsyncTokenizer"
-    "test_decode_skip_special_tokens"
-    "test_decode_stream_fallback"
-    "test_encode_special_tokens"
-    "test_from_pretrained"
-    "test_from_pretrained_revision"
-    "test_splitting"
-  ];
-
-  disabledTestPaths = [
-    # fixture 'model' not found
-    "benches/test_tiktoken.py"
+    # Require internet access
+    "test_honours_the_revision"
   ];
 
   meta = {
