From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] python3Packages.langchain-openai: 1.8.0 -> 1.8.11
Date: Tue, 22 Dec 2026 23:11:33 +0000
Message-ID: <606194.patch.160368910e98@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/160368910e98c347f7ac9711fd08729cfa42de7a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-openai/default.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index b1f39e40edf8..e746f89e6ea3 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-openai";
-  version = "1.8.0";
+  version = "1.8.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${finalAttrs.version}";
-    hash = "sha256-Vt7vzMlL/Iel79ZWEVtqQsPmOA7HpcWa/VdY6mgmdwo=";
+    hash = "sha256-YgSBE/0GSeI7fCEbKIpj4mLNYfFstBVfgCleV2YTh9o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/openai";
@@ -94,6 +94,9 @@ buildPythonPackage (finalAttrs: {
     "test_loads_openai_chat"
     "test_load_openai_chat"
     "test_format_message_content"
+
+    # TypeError: Invalid timeout: expected a number, `None`, a tuple or `httpx2.T...
+    "test_openai_client_caching"
   ];
 
   pythonImportsCheck = [ "langchain_openai" ];
@@ -107,6 +110,9 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
+  # allow building and testing in the sandbox
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/langchain-ai/langchain/releases/tag/${finalAttrs.src.tag}";
     description = "Integration package connecting OpenAI and LangChain";
