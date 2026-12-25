From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] datatrove: 0.2.0 -> 0.11.0
Date: Fri, 25 Dec 2026 17:39:16 +0000
Message-ID: <607317.patch.c52d37acaec6@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/c52d37acaec6c9b5071c644c93522283755ef74a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173916.tcRSQoKtGo1Rp0EJBiw0H2FNm865cedMbBvtxXC7lBg@z>

Diff: https://github.com/huggingface/datatrove/compare/v0.2.0...v0.11.0

Changelog: https://github.com/huggingface/datatrove/releases/tag/v0.11.0

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/da/datatrove/package.nix    | 133 ++++++++++++++++++-----
 pkgs/by-name/da/datatrove/xxhash-4.patch |  19 ++++
 2 files changed, 124 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/da/datatrove/xxhash-4.patch

diff --git a/pkgs/by-name/da/datatrove/package.nix b/pkgs/by-name/da/datatrove/package.nix
index d9c12161ce2d..01605d7edffc 100644
--- a/pkgs/by-name/da/datatrove/package.nix
+++ b/pkgs/by-name/da/datatrove/package.nix
@@ -2,64 +2,141 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
 let
-  version = "0.2.0";
+  # Avoid warcio's own test-only wsgiprox -> certauth dependency chain during
+  # strict top-level evaluation. Its runtime dependencies are unchanged.
+  warcioWithoutTests = python3Packages.warcio.overridePythonAttrs (_: {
+    doCheck = false;
+  });
 in
-python3Packages.buildPythonPackage {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "datatrove";
-  inherit version;
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datatrove";
-    tag = "v${version}";
-    hash = "sha256-2NJja2yWeHOgo1pCuwHN6SgYnsimuZdK0jE8ucTH4r8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xfi6NoW90+avsYqyURSDx2OMkhDHGVQcLhIWe5A6jUA=";
   };
 
-  nativeBuildInputs = with python3Packages; [ setuptools ];
+  # Adapt string hashing to xxhash 4 while preserving xxhash 3 digests.
+  # https://github.com/huggingface/datatrove/pull/519
+  patches = [ ./xxhash-4.patch ];
 
-  propagatedBuildInputs = with python3Packages; [
+  pythonRelaxDeps = [ "xxhash" ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     dill
     fsspec
     huggingface-hub
-    tokenizers
     humanize
     loguru
     multiprocess
     numpy
-    rich
+    tqdm
   ];
 
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
-  dependencies = with python3Packages; [
-    boto3
-    fasteners
-    huggingface-hub
-    moto
-    nltk
-    s3fs
-    xxhash
+  optional-dependencies = with python3Packages; {
+    cli = [ rich ];
+    io = [
+      datasets
+      faust-cchardet
+      orjson
+      pyarrow
+      python-magic
+      warcioWithoutTests
+      zstandard
+    ];
+    s3 = [ s3fs ];
+    processing = [
+      fasteners
+      ftfy
+      nltk
+      pyahocorasick
+      regex
+      tldextract
+      # datatrove 0.11.0 uses the legacy 0.x encoding API.
+      tokenizers_0
+      xxhash
+    ];
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      aiofiles
+      aiohttp
+      aiosqlite
+      boto3
+      httpx
+      hypothesis
+      moto
+      pandas
+      pytest-rerunfailures
+      pytest-timeout
+      pytest-xdist
+      pytestCheckHook
+      pyyaml
+      spacy
+    ]
+    ++ [ writableTmpDirAsHomeHook ]
+    ++ moto.optional-dependencies.s3
+    ++ moto.optional-dependencies.server
+    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  # Match upstream CI and prevent Jobs tests from sharing temporary logs across workers.
+  pytestFlags = [
+    "--dist"
+    "loadfile"
+  ];
+
+  disabledTests = [
+    # Require downloading datasets from the Hugging Face Hub.
+    "test_adapter_reader"
+    "test_read_dataset"
+    "test_read_streaming_dataset"
+    "test_sharding"
+
+    # Require downloading unigram frequencies.
+    "test_unigram_prob"
+
+    # Require downloading the default gpt2 tokenizer.
+    "test_counter_chain"
+    "test_count_eos_token_adds_one"
+    "test_token_counter"
+
+    # Require downloading a FastText language-identification model.
+    "test_lang_stats"
   ];
 
   disabledTestPaths = [
-    "tests/executor/test_local.py"
-    "tests/pipeline/test_filters.py"
-    "tests/pipeline/test_bloom_filter.py"
-    "tests/pipeline/test_minhash.py"
-    "tests/pipeline/test_sentence_deduplication.py"
-    "tests/pipeline/test_tokenization.py"
-    "tests/pipeline/test_exact_substrings.py"
+    # The Ray extra is not declared.
+    "tests/executor/test_ray.py"
+
+    # Require downloading the default gpt2 tokenizer.
+    "tests/pipeline/dedup/test_exact_substrings.py"
+    "tests/pipeline/tokens/test_tokenization.py"
+
+    # Require the multilingual extra and external tokenizer models.
+    "tests/pipeline/tokens/test_word_tokenizers.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "datatrove" ];
+
   meta = {
-    description = "Set of platform-agnostic customizable pipeline processing blocks for data processing";
+    description = "HuggingFace library to process and filter large amounts of webdata";
     homepage = "https://github.com/huggingface/datatrove";
-    changelog = "https://github.com/huggingface/datatrove/releases/tag/v${version}";
+    changelog = "https://github.com/huggingface/datatrove/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/da/datatrove/xxhash-4.patch b/pkgs/by-name/da/datatrove/xxhash-4.patch
new file mode 100644
index 000000000000..cc814ec0432c
--- /dev/null
+++ b/pkgs/by-name/da/datatrove/xxhash-4.patch
@@ -0,0 +1,19 @@
+diff --git a/src/datatrove/utils/hashes/xxhash.py b/src/datatrove/utils/hashes/xxhash.py
+--- a/src/datatrove/utils/hashes/xxhash.py
++++ b/src/datatrove/utils/hashes/xxhash.py
+@@ -1,9 +1,13 @@
+ import xxhash
+
+
+-def xxhash32(data: str | bytes):
++def xxhash32(data: str | bytes) -> int:
++    if isinstance(data, str):
++        data = data.encode("utf-8")
+     return xxhash.xxh32_intdigest(data)
+
+
+-def xxhash64(data: str | bytes):
++def xxhash64(data: str | bytes) -> int:
++    if isinstance(data, str):
++        data = data.encode("utf-8")
+     return xxhash.xxh64_intdigest(data)
