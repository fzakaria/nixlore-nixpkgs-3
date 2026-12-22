From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] python3Packages.langchain-openai: 1.8.0 -> 1.8.11
Date: Tue, 22 Dec 2026 23:11:33 +0000
Message-ID: <606194.patch.c26eed09d3ff@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/c26eed09d3ff8e380cc2d83334b7546cf0cb9ec9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-openai/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index b1f39e40edf8..35fc488f0423 100644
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
@@ -107,6 +107,9 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
+  # allow building and testing in the sandbox
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/langchain-ai/langchain/releases/tag/${finalAttrs.src.tag}";
     description = "Integration package connecting OpenAI and LangChain";
