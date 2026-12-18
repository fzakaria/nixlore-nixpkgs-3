From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-webui: 0.13.4 -> 0.14.1
Date: Fri, 18 Dec 2026 01:17:43 +0000
Message-ID: <604020.patch.ec2ef3384a1a@nixpkgs.nixlore.dev>
In-Reply-To: <604020@nixpkgs.nixlore.dev>
References: <604020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604020/commits/ec2ef3384a1a6df28d324ebfa228ea6dbae75a5a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.13.4...v0.14.1

Changelog: https://github.com/open-webui/open-webui/blob/v0.14.1/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 67 ++++++++++----------------
 1 file changed, 26 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 7ce5bee16115..07116afc69f6 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -8,20 +8,24 @@
 }:
 let
   pname = "open-webui";
-  version = "0.13.4";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-WIIkor+oU9Lr68AzBlmvdsTPbij+tW9ObXd81dGmIvo=";
+    hash = "sha256-/IK67evmZbD0R9isf3B8T1B54OPb8uJM7X81e1fM2EA=";
   };
 
-  # we need datasets_3 for SpeechT5 embeddings
-  datasets = python3Packages.datasets_3;
-  colbert-ai = python3Packages.colbert-ai.override {
-    inherit datasets;
-  };
+  python3Packages' = python3Packages.overrideScope (
+    final: prev: {
+      colbert-ai = python3Packages.colbert-ai.override {
+        datasets = prev.datasets_3;
+      };
+
+      pydantic-monty = prev.pydantic-monty_1;
+    }
+  );
 
   frontend = buildNpmPackage rec {
     pname = "open-webui-frontend";
@@ -35,7 +39,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-uw1FSeJxfCrqvxM6cPJcKOSOWG9g0VfaUUfGOVXIWco=";
+    npmDepsHash = "sha256-TnGdCKdTCToszY18SaTpBWzu9NBM/HaMDLV8IDo88ws=";
 
     npmFlags = [ "--force" ];
 
@@ -65,7 +69,7 @@ let
     '';
   };
 in
-python3Packages.buildPythonApplication (finalAttrs: {
+python3Packages'.buildPythonApplication (finalAttrs: {
   inherit pname version src;
   pyproject = true;
 
@@ -82,10 +86,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = true;
 
   dependencies =
-    with python3Packages;
+    with python3Packages';
     [
       accelerate
-      aiocache
       aiodns
       aiofiles
       aiohttp
@@ -94,26 +97,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
       anthropic
       apscheduler
       argon2-cffi
-      asgiref
       async-timeout
+      asyncssh
       authlib
+      av
       azure-ai-documentintelligence
       azure-identity
       azure-storage-blob
       bcrypt
       beautifulsoup4
-      black
       boto3
       brotli
-      brotlicffi
       chardet
       chromadb
       cryptography
-      datasets
+      # overrideScope cannot be used for datasets, as that breaks accelerate's tests
+      datasets_3
       ddgs
-      docx2txt
       einops
-      fake-useragent
       fastapi
       faster-whisper
       fpdf2
@@ -124,16 +125,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
       google-cloud-storage
       google-genai
       google-re2
-      googleapis-common-protos
       hiredis
       httpx
       httpx2
+      icalendar
       itsdangerous
+      jiter
       joserfc
-      langchain
-      langchain-classic
-      langchain-community
-      langchain-text-splitters
       ldap3
       loguru
       lxml
@@ -141,10 +139,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mcp
       msoffcrypto-tool
       nltk
+      olefile
       onnxruntime
       openai
       opencv-python-headless
-      openpyxl
       opensearch-py
       opentelemetry-api
       opentelemetry-exporter-otlp
@@ -158,32 +156,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
       opentelemetry-instrumentation-sqlalchemy
       opentelemetry-instrumentation-system-metrics
       opentelemetry-sdk
-      orjson
       pandas
       pillow
-      psutil
       psycopg
       pyarrow
       pycrdt
       pydantic
-      pydub
+      pydantic-monty
       pyjwt
       pymdown-extensions
-      pymysql
       pyotp
-      pypandoc
       pypdf
-      python-docx
+      python-calamine
       python-dotenv
-      python-mimeparse
       python-multipart
-      python-pptx
       python-socketio
+      python3-saml
       pytube
-      pytz
-      pyxlsb
       qrcode
-      rank-bm25
       rapidocr
       redis
       regex
@@ -191,6 +181,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       restrictedpython
       sentence-transformers
       sentencepiece
+      snowballstemmer
       soundfile
       sqlalchemy
       starlette-compress
@@ -199,7 +190,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       transformers
       uvicorn
       validators
-      xlrd
       youtube-transcript-api
     ]
     ++ (with httpx.optional-dependencies; brotli ++ cli ++ http2 ++ socks ++ zstd)
@@ -219,10 +209,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mariadb
     ];
 
-    unstructured = [
-      unstructured
-    ];
-
     all = [
       azure-search-documents
       colbert-ai
@@ -236,8 +222,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       weaviate-client
     ]
     ++ finalAttrs.passthru.optional-dependencies.mariadb
-    ++ finalAttrs.passthru.optional-dependencies.postgres
-    ++ finalAttrs.passthru.optional-dependencies.unstructured;
+    ++ finalAttrs.passthru.optional-dependencies.postgres;
   };
 
   pythonImportsCheck = [ "open_webui" ];
