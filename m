From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] python3Packages.sphinx-llm: 0.4.1 -> 1.2.0
Date: Mon, 28 Dec 2026 03:58:41 +0000
Message-ID: <608339.patch.04c39ec0c561@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/04c39ec0c5610e7cde0a7512149bd483a813c7a9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/sphinx-llm/default.nix     | 46 ++++++++++++++++---
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-llm/default.nix b/pkgs/development/python-modules/sphinx-llm/default.nix
index b63dfa9eea07..c24f6c0d6f93 100644
--- a/pkgs/development/python-modules/sphinx-llm/default.nix
+++ b/pkgs/development/python-modules/sphinx-llm/default.nix
@@ -1,24 +1,32 @@
 {
   lib,
   fetchFromGitHub,
+  fetchPypi,
+  fastcore,
+  mistletoe,
+  setuptools,
   buildPythonPackage,
   hatchling,
   hatch-vcs,
+  docutils,
+  markdown-it-py,
   sphinx,
   sphinx-markdown-builder,
-  langchain-ollama,
+  httpx,
+  myst-parser,
+  openai,
   pytestCheckHook,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-llm";
-  version = "0.4.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "sphinx-llm";
-    tag = finalAttrs.version;
-    hash = "sha256-hrJ2g4Zcjs0ojueCtrMpsMv1MRwd5kuBFYI4cnhPZrs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fJ1knfg4O87GI7Xri0474UvOjCreVsjvGhbPHEPNV90=";
   };
 
   build-system = [
@@ -27,12 +35,38 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    docutils
+    markdown-it-py
     sphinx
     sphinx-markdown-builder
-    langchain-ollama
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies.gen = [ openai ];
+
+  nativeCheckInputs = [
+    (buildPythonPackage rec {
+      pname = "llms-txt";
+      version = "0.0.6";
+      pyproject = true;
+      src = fetchPypi {
+        pname = "llms_txt";
+        inherit version;
+        hash = "sha256-N1wXQIqEaGOe+6b6wiNVsK08u02iCvL/ou6UoGZpoVc=";
+      };
+      build-system = [ setuptools ];
+      dependencies = [
+        fastcore
+        httpx
+        mistletoe
+      ];
+      pythonImportsCheck = [ "llms_txt" ];
+      meta.license = lib.licenses.asl20;
+    })
+    httpx
+    myst-parser
+    openai
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "sphinx_llm.txt"
