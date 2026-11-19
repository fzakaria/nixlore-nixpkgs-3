From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/76] python3Packages.langchain-openai: enable building in sandbox
Date: Thu, 19 Nov 2026 16:45:15 +0000
Message-ID: <590520.patch.89c63e59dce0@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/89c63e59dce0cd7aa4b71a1cb02dbee96ed28bfe
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin SWE-2.1
---
 pkgs/development/python-modules/langchain-openai/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index cd44dcd3e686..267b13383152 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -111,6 +111,9 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
+  # required to build in the darwin sandbox
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/langchain-ai/langchain/releases/tag/${finalAttrs.src.tag}";
     description = "Integration package connecting OpenAI and LangChain";
