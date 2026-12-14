From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai-{core,cli}: 1.15.45 -> 1.15.52
Date: Mon, 14 Dec 2026 13:51:24 +0000
Message-ID: <602330.patch.756d9000cd26@nixpkgs.nixlore.dev>
In-Reply-To: <602330@nixpkgs.nixlore.dev>
References: <602330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602330/commits/756d9000cd26fa7d6488e981ce37a304dd2537a2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crewai-cli/default.nix        |  2 +-
 .../python-modules/crewai-core/default.nix       |  4 ++--
 .../python-modules/crewai/default.nix            | 16 +++++++++++++++-
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crewai-cli/default.nix b/pkgs/development/python-modules/crewai-cli/default.nix
index 4105ea90d3f1..07f01d25adf4 100644
--- a/pkgs/development/python-modules/crewai-cli/default.nix
+++ b/pkgs/development/python-modules/crewai-cli/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-cli";
-  version = "1.15.45";
+  version = "1.15.52";
   pyproject = true;
 
   inherit (crewai-core) src;
diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
index 714b7579bd1e..a720ea79d41e 100644
--- a/pkgs/development/python-modules/crewai-core/default.nix
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-core";
-  version = "1.15.45";
+  version = "1.15.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-zrZLtQr/qV79tdx0evGUxmSaGa983xc+62zCk4XjmyI=";
+    hash = "sha256-lyG3w2nvFkMFccnKIC+hprQ3gcxDcNxhE3nbd3HFgDk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 8d1f9a7a2b7e..30ae8790fef3 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.45";
+  version = "1.15.52";
   pyproject = true;
 
   inherit (crewai-core) src;
@@ -155,6 +155,9 @@ buildPythonPackage (finalAttrs: {
     # Spawns `python -I`, which ignores PYTHONPATH
     "tests/rag/config/test_chromadb_optional.py"
 
+    # Incompatible with mcp 2.x
+    "tests/mcp/test_mcp_auth.py"
+
     # Incompatible with a2a-sdk 1.x
     "tests/a2a"
     "tests/agents/test_a2a_trust_completion_status.py"
@@ -487,12 +490,16 @@ buildPythonPackage (finalAttrs: {
     "test_adelete_collection"
 
     # Tests requiring crewai-tools
+    "test_a_failed_connection_names_only_its_own_ref"
     "test_a_platform_ref_amp_cannot_resolve_names_the_app"
     "test_agent_kickoff_async_stops_on_apps_amp_cannot_resolve"
     "test_agent_kickoff_stops_on_apps_amp_cannot_resolve"
+    "test_all_platform_tool_refs_resolve_in_one_call_where_the_first_was"
+    "test_an_error_without_selectors_names_every_platform_ref"
     "test_crew_kickoff_async_stops_on_apps_amp_cannot_resolve"
     "test_crew_kickoff_stops_on_apps_amp_cannot_resolve"
     "test_crew_prepare_tools_warns_on_empty_apps"
+    "test_empty_platform_ref_fails_before_any_platform_call"
     "test_get_platform_tools_names_no_app_for_another_failure"
     "test_get_platform_tools_quiet_when_tools_resolve"
     "test_get_platform_tools_raises_for_the_apps_amp_cannot_resolve"
@@ -504,9 +511,11 @@ buildPythonPackage (finalAttrs: {
     "test_get_platform_tools_warns_when_token_is_missing"
     "test_non_ok_response_becomes_a_tool_failure"
     "test_ok_response_still_returns_json"
+    "test_other_platform_errors_name_every_platform_ref"
     "test_platform_tool_discovery_errors_are_json_project_errors"
     "test_platform_tool_refs_materialize_multiple_application_tools"
     "test_the_unresolved_apps_warning_names_a_yaml_folded_role_without_the_newline"
+    "test_unresolvable_apps_name_only_their_platform_refs"
     "test_unresolved_apps_still_raise_where_user_warnings_are_errors"
 
     # Tests requiring crewai-files
@@ -526,8 +535,10 @@ buildPythonPackage (finalAttrs: {
     "test_http_transport_connect_raises_authentication_error_for_403"
     "test_http_transport_connect_raises_http_error_for_non_auth_status"
     "test_http_transport_connect_timeout_recovers_auth_on_exit"
+    "test_http_transport_opens_the_sdk_context_in_the_calling_task"
     "test_non_text_blocks_become_placeholders"
     "test_remaining_block_types"
+    "test_url_path_keeps_other_tools_and_warns"
 
     # uv fails in the sandbox
     "test_json_runner_imports_with_older_project_env_crewai_core"
@@ -590,6 +601,9 @@ buildPythonPackage (finalAttrs: {
     # Tests time dependent
     "test_older_than"
 
+    # Fails on Python 3.14
+    "test_a_path_too_long_for_the_filesystem_is_refused_without_leaking_the_host_path"
+
     # Flaky (event order)
     "test_conversational_turn_emits_message_and_route_events"
     "test_same_identifier_creates_new_versions_and_emits_events"
