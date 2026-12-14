From: "motoki317" <motoki317@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-genai: 2.33.0 -> 3.9.0
Date: Mon, 14 Dec 2026 05:13:10 +0000
Message-ID: <602187.patch.634ad2ee70b7@nixpkgs.nixlore.dev>
In-Reply-To: <602187@nixpkgs.nixlore.dev>
References: <602187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602187/commits/634ad2ee70b79cdf4d2b2249dd3fb2e64d9f3165
X-GitHub-Login: motoki317
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214051310.rwOUlMy7-7Np48qTyyluxRr2wLa0CNIK4rjnXz_m6b8@z>

Changelog: https://github.com/googleapis/python-genai/blob/v3.9.0/CHANGELOG.md
Assisted-by: FreeHand (OpenAI gpt-6.3-astra)
---
 .../google-cloud-aiplatform/default.nix       |  2 +
 .../python-modules/google-genai/default.nix   | 51 +++++++++++++++----
 .../default.nix                               |  2 +
 .../patches/google-genai-3.patch              | 11 ++++
 pkgs/servers/home-assistant/tests.nix         |  4 ++
 5 files changed, 60 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/patches/google-genai-3.patch

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
index 7a5e5fe9d069..3bc438c8e78c 100644
--- a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -55,6 +55,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "google-genai" ];
+
   dependencies = [
     google-cloud-bigquery
     google-cloud-resource-manager
diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 628af03bad67..a30a500bff8b 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -6,15 +6,24 @@
   fetchFromGitHub,
   google-auth,
   httpx,
+  httpx2,
   lib,
   packaging,
+  pillow,
   pkginfo,
+  protobuf,
   pydantic,
+  pyopenssl,
+  pytest-asyncio,
   pytestCheckHook,
   requests,
+  sentencepiece,
   setuptools,
   sniffio,
   tenacity,
+  torch,
+  torchvision,
+  transformers,
   twine,
   typing-extensions,
   websockets,
@@ -22,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "2.33.0";
+  version = "3.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-tu/RwGkneYEgXpcpC96YNKLRBadxhYh3dHvPNW4YEtM=";
+    hash = "sha256-BNvqkWfg0S12pTfgDmDcRWwidlZDkYBA9ha/T+6/iLU=";
   };
 
   build-system = [
@@ -39,17 +48,13 @@ buildPythonPackage rec {
     twine
   ];
 
-  pythonRelaxDeps = [
-    "google-auth"
-    "tenacity"
-    "websockets"
-  ];
+  pythonRelaxDeps = [ "tenacity" ];
 
   dependencies = [
     anyio
     distro
     google-auth
-    httpx
+    httpx2
     pydantic
     requests
     sniffio
@@ -61,16 +66,42 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     aiohttp = [ aiohttp ];
+    httpx = [ httpx ];
+    httpx2 = [ ];
+    local-tokenizer = [
+      protobuf
+      sentencepiece
+    ];
+    local-tokenizer-transformers = optional-dependencies.local-tokenizer ++ [
+      pillow
+      torch
+      torchvision
+      transformers
+    ];
+    pillow = [ pillow ];
+    pyopenssl = [ pyopenssl ];
   };
 
   pythonImportsCheck = [ "google.genai" ];
 
   nativeCheckInputs = [
+    aiohttp
+    httpx
+    pillow
+    pytest-asyncio
     pytestCheckHook
   ];
 
-  # ValueError: GOOGLE_GENAI_REPLAYS_DIRECTORY environment variable is not set
-  doCheck = false;
+  # Integration tests require API replays not shipped in the source archive.
+  pytestFlags = [
+    "google/genai/tests/client"
+    "google/genai/tests/common"
+    "google/genai/tests/errors"
+    "google/genai/tests/types"
+  ];
+
+  # The upstream session mock misses a request to aiplatform.googleapis.com.
+  disabledTests = [ "test_aiohttp_retries_failed_request_retries_unsuccessfully_mtls" ];
 
   meta = {
     changelog = "https://github.com/googleapis/python-genai/blob/${src.tag}/CHANGELOG.md";
diff --git a/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix b/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix
index 1a9b4f3aa1d5..0f8e1ab0de7a 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-google-genai/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [ "google-genai" ];
+
   dependencies = [
     llama-index-core
     google-genai
diff --git a/pkgs/servers/home-assistant/patches/google-genai-3.patch b/pkgs/servers/home-assistant/patches/google-genai-3.patch
new file mode 100644
index 000000000000..d4e259f3854a
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/google-genai-3.patch
@@ -0,0 +1,11 @@
+--- a/tests/components/google_generative_ai_conversation/test_conversation.py
++++ b/tests/components/google_generative_ai_conversation/test_conversation.py
+@@ -302,4 +302,8 @@
+         "tool_response": None,
+         "video_metadata": None,
++        "audio_metadata": None,
++        "document_metadata": None,
++        "image_metadata": None,
++        "spreadsheet_metadata": None,
+         "audio_transcription": None,
+     }
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index a052d09bbe44..da04f879bf2d 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -172,6 +172,10 @@ lib.genAttrs home-assistant.supportedComponentsWithTests (
     pname = "homeassistant-test-${component}";
     pyproject = false;
 
+    patches =
+      old.patches
+      ++ lib.optional (component == "google_generative_ai_conversation") ./patches/google-genai-3.patch;
+
     dontBuild = true;
     dontInstall = true;
 
