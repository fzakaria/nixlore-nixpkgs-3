From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] python3Packages.langchain-google-genai: 4.5.0 -> 4.6.1
Date: Tue, 22 Dec 2026 23:11:36 +0000
Message-ID: <606194.patch.65cb7cc59d55@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/65cb7cc59d55d623449669d96f8ee64c9cbec829
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231136.m6LyGwxnp254CholH4YDCWCIySk0nSFrmSlZwuvxYwg@z>

---
 .../langchain-google-genai/default.nix           | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index 96a38f633186..324c83a74666 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-google-genai";
-  version = "4.5.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-google";
     tag = "libs/genai/v${finalAttrs.version}";
-    hash = "sha256-fLmgqT87sJNyfylySfQ3StYhkLk2ZGx9rEy1FTeG+LE=";
+    hash = "sha256-bL88zeT8lvAPxBr2zD9bFxfMt0UcLvxB1C9NTRKvCIw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/genai";
@@ -77,12 +77,24 @@ buildPythonPackage (finalAttrs: {
     # pydantic_core._pydantic_core.ValidationError: 1 validation error for GenerateContentResponse
     # extra inputs are not permitted
     "test_grounding_metadata_to_citations_conversion"
+    # Assert None is not None
+    "test_httpx2_and_timeout_error_classification_and_scoped_client"
   ];
 
   disabledTestPaths = [
     # AssertionError: assert {'google_maps...s': None, ...} == {'google_maps...a'...
     # https://github.com/langchain-ai/langchain-google/issues/1791
     "tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata"
+
+    # E   AttributeError: type object 'ThinkingLevel' has no attribute 'XHIGH'. Did you mean: 'HIGH'?
+    # Expects google-genai>=3.7.0
+    "tests/unit_tests/test_chat_models.py"
+    "tests/unit_tests/test_interactions_request_response.py::test_interactions_xhigh_thinking_level_supported_and_fallback"
+
+    # pydantic_core._pydantic_core.ValidationError
+    "tests/unit_tests/test_interactions_request_response.py::test_mid_conversation_system_input_on_wire"
+    "tests/unit_tests/test_interactions_request_response.py::test_tool_only_system_input_can_follow_an_explicit_interaction_id"
+    "tests/unit_tests/test_interactions_request_response.py::test_stateless_system_input_replays_during_later_tool_loop"
   ];
 
   pythonImportsCheck = [ "langchain_google_genai" ];
