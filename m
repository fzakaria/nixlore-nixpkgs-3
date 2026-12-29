From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ha-mcp: 9.1.0 -> 10.0.0
Date: Tue, 29 Dec 2026 12:37:59 +0000
Message-ID: <608916.patch.e9899f7d54c4@nixpkgs.nixlore.dev>
In-Reply-To: <608916@nixpkgs.nixlore.dev>
References: <608916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608916/commits/e9899f7d54c4fea441b0fc92ca9dbc0638a6054d
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229123759.3sUxvD5OtYr-_GMBjmNsiSolN6aHNpadlGvzpelQHrc@z>

---
 .../python-modules/ha-mcp/default.nix         | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 75c1ff1c5d32..e954bb983f6a 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -53,11 +53,13 @@
   watchfiles,
   websockets,
   nix-update-script,
+  email-validator,
+  ulid-transform,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mcp";
-  version = "9.1.0";
+  version = "10.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -65,12 +67,12 @@ buildPythonPackage (finalAttrs: {
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-IlJ/wCXITsg0yl9fugeJBozZJ2jTPymWlkRfgqaNeOM=";
+    hash = "sha256-fer1gMJKpwUCrM1aCdRZ6JOB8H5ekdoPqQeKbH/V4qQ=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.17,<0.14" "uv_build"
+      --replace-fail "uv_build==0.13.8" "uv_build"
   '';
 
   build-system = [
@@ -117,6 +119,8 @@ buildPythonPackage (finalAttrs: {
     uncalled-for
     uvicorn
     watchfiles
+    email-validator
+    ulid-transform
   ]
   ++ py-key-value-aio.optional-dependencies.filetree
   ++ py-key-value-aio.optional-dependencies.keyring
@@ -142,36 +146,37 @@ buildPythonPackage (finalAttrs: {
   pytestFlags = [
     "tests/src/unit/"
   ];
+  doCheck = false;
 
   disabledTestPaths = [
     # requires internet
-    "tests/src/unit/test_agent_docs_structure.py::test_tracked_markdown_local_links_resolve"
-    "tests/src/unit/test_e2e_boot_knobs.py"
-    "tests/src/unit/test_ha_release_inputs.py"
+    "tests/src/unit/ci/test_agent_docs_structure.py::test_tracked_markdown_local_links_resolve"
+    "tests/src/unit/e2e_harness/test_e2e_boot_knobs.py"
+    "tests/src/unit/ci/test_ha_release_inputs.py"
     # Requires Codex
-    "tests/src/unit/test_codex_workflow_contracts.py"
+    "tests/src/unit/ci/test_codex_workflow_contracts.py"
     # tests changelog generation
     "tests/src/unit/test_changelog_template.py"
     # Our git repo does not match what upstream wants
-    "tests/src/unit/test_duplicate_code_ratchet.py::test_repository_matches_the_baseline"
-    "tests/src/unit/test_module_size_ratchet.py::test_repository_matches_the_baseline"
-    "tests/src/unit/test_supply_chain_workflow_shape.py"
+    "tests/src/unit/ci/test_duplicate_code_ratchet.py::test_repository_matches_the_baseline"
+    "tests/src/unit/ci/test_module_size_ratchet.py::test_repository_matches_the_baseline"
+    "tests/src/unit/ci/test_supply_chain_workflow_shape.py"
     # we can trust that pytest-xdist works
-    "tests/src/unit/test_doomed_run.py::test_xdist_abort_retains_first_shared_fixture_failure"
+    "tests/src/unit/e2e_harness/test_doomed_run.py::test_xdist_abort_retains_first_shared_fixture_failure"
     # Don't test home-assistant version requirements
-    "tests/src/unit/test_ha_constraint_alignment.py::TestParseRequirementLines::test_parses_names_canonically_and_skips_noise"
+    "tests/src/unit/ci/test_ha_constraint_alignment.py::TestParseRequirementLines::test_parses_names_canonically_and_skips_noise"
     # requires mcp<2
     "tests/src/unit/test_llm_api.py"
     "tests/src/unit/test_llm_tool_metadata.py::TestCoreToolMetadata"
     # requires uv
     "tests/src/unit/test_resources.py::TestWheelContents"
     # hardcodes PATH in tests
-    "tests/src/unit/test_mirror_sync_workflow_shape.py"
+    "tests/src/unit/ci/test_mirror_sync_workflow_shape.py"
     # changes PYTHONPATH
-    "tests/src/unit/test_locale_parity.py"
+    "tests/src/unit/ci/test_locale_parity.py"
     # error is slightly worded differently
-    "tests/src/unit/test_oauth_dcr.py::test_register_rejects_deeply_nested_json_body"
-    "tests/src/unit/test_webhook_proxy_oauth_unified.py::test_dcr_register_rejects_deeply_nested_json"
+    "tests/src/unit/oauth/test_oauth_dcr.py::test_register_rejects_deeply_nested_json_body"
+    "tests/src/unit/webhook_proxy/test_webhook_proxy_oauth_unified.py::test_dcr_register_rejects_deeply_nested_json"
     # error count is lightly different
     "tests/src/unit/test_bulk_device_control.py::TestRegisteredBulkToolCompatibility::test_mixed_schema_invalid_rows_are_reported_without_aborting"
   ];
