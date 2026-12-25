From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] python3Packages: add huggingface compatibility aliases
Date: Fri, 25 Dec 2026 17:39:03 +0000
Message-ID: <607317.patch.6be3bcab7b4b@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/6be3bcab7b4b997b3c846b04d922e6db702688e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173903.b7s_cNJXD-VhTCkkwp2ThooVnO7Tut420rIqnghXT2s@z>

Add tokenizers_0 for legacy Tokenizers 0.x consumers and transformers_5_25 for consumers requiring Transformers <5.26.

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/tokenizers/0.nix           | 162 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  11 ++
 2 files changed, 173 insertions(+)
 create mode 100644 pkgs/development/python-modules/tokenizers/0.nix

diff --git a/pkgs/development/python-modules/tokenizers/0.nix b/pkgs/development/python-modules/tokenizers/0.nix
new file mode 100644
index 000000000000..135a8e5bccea
--- /dev/null
+++ b/pkgs/development/python-modules/tokenizers/0.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  linkFarm,
+  fetchurl,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cargo,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  setuptools-rust,
+
+  # buildInputs
+  openssl,
+  oniguruma,
+
+  # dependencies
+  huggingface-hub,
+
+  # tests
+  datasets,
+  numpy,
+  pytest-asyncio,
+  pytestCheckHook,
+  requests,
+  tiktoken,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  fetchTestData =
+    name: hash:
+    fetchurl {
+      url = "https://huggingface.co/datasets/hf-internal-testing/tokenizers-test-data/resolve/main/${name}";
+      inherit hash;
+    };
+
+  # The test suite downloads those files from the `hf-internal-testing/tokenizers-test-data`
+  # dataset. See https://github.com/huggingface/tokenizers/blob/main/bindings/python/tests/utils.py
+  test-data = linkFarm "tokenizers-test-data" (
+    lib.mapAttrs fetchTestData {
+      "albert-base-v1-tokenizer.json" = "sha256-biqj1cpMaEG8NqUCgXnLTWPBKZMfoY/OOP2zjOxNKsM=";
+      "bert-base-uncased-vocab.txt" = "sha256-B+ztN1zsFE0nyQAkHz4zlHjeyVj5L928VR8pXJkgOKM=";
+      "bert-wiki.json" = "sha256-i533xC8J5CDMNxBjo+p6avIM8UOcui8RmGAmK0GmfBc=";
+      "big.txt" = "sha256-+gZsfUDw8gGsQUTmUqpiQw5YprOAXscGUPZ42lgE6Hs=";
+      "openai-gpt-merges.txt" = "sha256-Dqm1GuaVBzzYceA1j3AWMR1nGn/zlj42fVI2Ui8pRyU=";
+      "openai-gpt-vocab.json" = "sha256-/fSbGefeI2hSCR2gm4Sno81eew55kWN2z0X2uBJ7gHg=";
+      "roberta-base-merges.txt" = "sha256-HOFmR3PFDz4MyIQmGak+3EYkUltyixiKngvjO3cmrcU=";
+      "roberta-base-vocab.json" = "sha256-nn9jwtFdZmtS4h0lDS5RO4fJtxPPpph6gu2J5eblBlU=";
+      "small.txt" = "sha256-sE7qWm92PyCeBF5PYJDASlT7wkAOdmLtIegrGh2sQVc=";
+      "tokenizer-wiki.json" = "sha256-ipY9d5DR5nxoO6kj7rItueZ9AO5wq9+Nzr6GuEIfIBI=";
+    }
+  );
+in
+# Legacy 0.x API for consumers that have not adopted the breaking 1.x API.
+# https://github.com/huggingface/transformers/pull/49764
+buildPythonPackage (finalAttrs: {
+  pname = "tokenizers";
+  version = "0.23.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "tokenizers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vpEkYbELFqS1Jt3q0AxCAkmMO5uiCwkYS0ugicQz7Bc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    hash = "sha256-LODG+UHDXT5KeJpzytD+tZx5SHydfE8KqzEtwL0iy/o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/bindings/python";
+
+  nativeBuildInputs = [
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+    setuptools-rust
+  ];
+
+  buildInputs = [
+    openssl
+    oniguruma
+  ];
+
+  dependencies = [
+    huggingface-hub
+  ];
+
+  nativeCheckInputs = [
+    datasets
+    numpy
+    pytest-asyncio
+    pytestCheckHook
+    requests
+    tiktoken
+    writableTmpDirAsHomeHook
+  ];
+
+  postUnpack =
+    # Add data files for tests, otherwise tests attempt network access
+    ''
+      mkdir $sourceRoot/tests/data
+      ln -s ${test-data}/* $sourceRoot/tests/data/
+    '';
+
+  postPatch =
+    # Read the test data from the local `tests/data` directory populated in `postUnpack`
+    # rather than downloading it from the Hugging Face Hub
+    ''
+      substituteInPlace tests/utils.py \
+        --replace-fail \
+          'return hf_hub_download(repo_id=HF_TEST_REPO, filename=filename, repo_type="dataset")' \
+          'return os.path.join(DATA_PATH, filename)'
+    '';
+
+  pythonImportsCheck = [ "tokenizers" ];
+
+  passthru = {
+    # Keep the legacy 0.x API for consumers that have not adopted 1.x.
+    skipBulkUpdate = true;
+  };
+
+  disabledTests = [
+    # Downloads a dataset using the `datasets` module
+    "TestTrainFromIterators"
+
+    # Require downloading models from the Hugging Face Hub
+    "TestAsyncTokenizer"
+    "test_decode_skip_special_tokens"
+    "test_decode_stream_fallback"
+    "test_encode_special_tokens"
+    "test_from_pretrained"
+    "test_from_pretrained_revision"
+    "test_splitting"
+  ];
+
+  disabledTestPaths = [
+    # fixture 'model' not found
+    "benches/test_tiktoken.py"
+  ];
+
+  meta = {
+    description = "Fast State-of-the-Art Tokenizers optimized for Research and Production";
+    homepage = "https://github.com/huggingface/tokenizers";
+    changelog = "https://github.com/huggingface/tokenizers/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..4a6af1c7dff5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21404,6 +21404,7 @@ self: super: with self; {
   tokenize-rt = callPackage ../development/python-modules/tokenize-rt { };
 
   tokenizers = callPackage ../development/python-modules/tokenizers { };
+  tokenizers_0 = callPackage ../development/python-modules/tokenizers/0.nix { };
 
   tokenlib = callPackage ../development/python-modules/tokenlib { };
 
@@ -21624,6 +21625,16 @@ self: super: with self; {
 
   transformers_4 = callPackage ../development/python-modules/transformers/4.nix { };
 
+  transformers_5_25 =
+    (callPackage ../development/python-modules/transformers { }).overridePythonAttrs
+      (old: {
+        version = "5.25.1";
+        src = old.src.override {
+          tag = "v5.25.1";
+          hash = "sha256-arHzccvHQAN5FPbRpciOTen26r4fDX9Y7UQr8MdeHFw=";
+        };
+      });
+
   transforms3d = callPackage ../development/python-modules/transforms3d { };
 
   transitions = callPackage ../development/python-modules/transitions { };
