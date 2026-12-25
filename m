From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] python3Packages.smolagents: 1.26.0 -> 1.26.2
Date: Fri, 25 Dec 2026 17:39:13 +0000
Message-ID: <607317.patch.de2e95ada848@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/de2e95ada84851784f21996911018b8e8393d452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173913.o9bgpitLblPMWmOKFX0_BpToGr-H2IKl2Kpt6TDv9Rk@z>

Diff: https://github.com/huggingface/smolagents/compare/v1.26.0...v1.26.2

Changelog: https://github.com/huggingface/smolagents/releases/tag/v1.26.2

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/smolagents/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 19fa017a1e40..427c72b048e2 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -29,7 +29,7 @@
   # litellm
   litellm,
   # mcp
-  mcp,
+  mcp_1,
   mcpadapt,
   # openai
   openai,
@@ -54,21 +54,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smolagents";
-  version = "1.26.0";
+  version = "1.26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "smolagents";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FYxPz5vmISSgWDVBaRmnEygP60IkUHUtojMSXluEiJg=";
+    hash = "sha256-xDH7UzMw9cF97O1us4ThCDjrsI4PdX10OfLKXgOM410=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "huggingface-hub"
-  ];
   dependencies = [
     huggingface-hub
     jinja2
@@ -95,9 +92,10 @@ buildPythonPackage (finalAttrs: {
     # ];
     gradio = [ gradio ];
     litellm = [ litellm ];
+    # mcpadapt is not yet compatible with MCP 2.x
     mcp = [
-      mcp
-      mcpadapt
+      mcp_1
+      (mcpadapt.override { mcp = mcp_1; })
     ];
     # modal = [
     #   modal
