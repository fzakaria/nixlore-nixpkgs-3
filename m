From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp: 3.4.7 -> 3.4.18
Date: Tue, 29 Dec 2026 21:31:35 +0000
Message-ID: <609134.patch.99615a609c5f@nixpkgs.nixlore.dev>
In-Reply-To: <609134@nixpkgs.nixlore.dev>
References: <609134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609134/commits/99615a609c5f8f2ab7d5da396296c6a1554223fa
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Helium)
---
 pkgs/development/python-modules/fastmcp/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 25efc1870dd8..5051685252b2 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -30,19 +30,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
-  version = "3.4.7";
+  version = "3.4.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "fastmcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EysVbtFbop5ENupc9T5EmtUSZ8osVtQSzpwa6rea/OQ=";
+    hash = "sha256-iNoXwka9GNKQ/zEQO9K2BGh3yB322JRfYwgsUtVWo0E=";
   };
 
   patches = [
     # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to the next release
+    # TODO: remove when updating to a release that includes this fix
     (fetchpatch {
       url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
       includes = [ "fastmcp_slim/fastmcp/tools/function_tool.py" ];
@@ -119,11 +119,15 @@ buildPythonPackage (finalAttrs: {
 
     # Requires prefab-ui (optional dependency)
     # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
+    "TestPickerForm"
     "TestPrefabAppConfig"
     "test_doc_examples_quality"
     "test_run_dev_apps_with_host"
     "test_run_dev_apps_log_panel_propagation"
 
+    # AssertionError: extra 'issuer': None field with mcp_1 1.30.0
+    "test_storage_data_structure"
+
     # AssertionError: assert 'INFO' == 'DEBUG'
     "test_temporary_settings"
 
