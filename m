From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headroom: 0.46.0 -> 0.47.0
Date: Fri, 01 Jan 2027 00:06:51 +0000
Message-ID: <609985.patch.ddf066fa5932@nixpkgs.nixlore.dev>
In-Reply-To: <609985@nixpkgs.nixlore.dev>
References: <609985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609985/commits/ddf066fa5932ae9a2e2d16746b489857ee477219
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/headroomlabs-ai/headroom/compare/v0.46.0...v0.47.0

Changelog: https://github.com/headroomlabs-ai/headroom/releases/tag/v0.47.0

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/he/headroom/package.nix          | 59 ++++++++++++++-----
 .../preserve-sandbox-proxy-environment.patch  |  3 +-
 ...estore-cli-main-before-offline-check.patch |  9 ++-
 3 files changed, 50 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index 9e73032b7a28..f1b391792477 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -28,14 +28,17 @@ let
     ast-grep-cli
     click
     datasets
-    fakeredis
     fastapi
     fastembed
+    filelock
     h2
+    hf-xet
     httpx
+    huggingface-hub
     jinja2
     litellm
     magika
+    markdown-it-py
     mcp
     numpy
     onnxruntime
@@ -44,17 +47,18 @@ let
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-http
     opentelemetry-sdk
-    orjson
     pillow
     pydantic
     python-socks
     pyyaml
     rapidocr
+    redis
     rich
     scikit-learn
     sentence-transformers
     sentencepiece
     sqlite-vec
+    starlette
     tiktoken
     tomlkit
     torch
@@ -109,7 +113,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "headroom";
-  version = "0.46.0";
+  version = "0.47.0";
   pyproject = true;
 
   # Many tests bind local sockets
@@ -119,7 +123,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "headroomlabs-ai";
     repo = "headroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qECM4aUQc9BS2hzwt5oXf9nyNccXfd9y3UmNSD64Z2g=";
+    hash = "sha256-XQp3Fm7uNpjTBsPSejGJJHmUbCFWV5aL1yfe71gXILo=";
   };
 
   patches = [
@@ -131,7 +135,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-F0eNPLA6d87nNi8iU73Yt+AU5r6xlcBMeyB0yJtiZVQ=";
+    hash = "sha256-g+A976FsVWCx21eAYZpIbG0KsTsv4hsg+MOkfHDrEtY=";
   };
 
   build-system = [
@@ -143,6 +147,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     # Upstream only raised these floors for CVE fixes
+    "litellm"
     "opentelemetry-api"
   ];
   inherit dependencies;
@@ -177,11 +182,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   disabledTests = [
     # These tests cover service/process management or platform behavior untestable in the sandbox.
 
-    # tests/test_cli/test_mcp_reconcile.py: 1/18 disabled
+    # tests/test_cli/test_mcp_reconcile.py: 1/21 disabled
     "test_ordinary_install_does_not_adopt_serena"
 
-    # tests/test_cli_update.py: 1/28 disabled
-    # The version probe drops PYTHONPATH, losing the installed Nix package's metadata.
+    # tests/test_cli_update.py: 2/44 disabled
+    # These subprocesses use -P or drop PYTHONPATH, losing pip or Nix package metadata.
+    "test_cwd_pip_package_is_not_imported_by_update_argv"
     "test_version_probe_ignores_metadata_in_the_working_directory"
 
     # tests/test_cli_proxy_improvements.py: 2/58 disabled
@@ -208,11 +214,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_abandoned_queued_job_never_runs_while_peer_completes"
     "test_one_timeout_does_not_destroy_a_concurrent_request"
 
-    # tests/test_install/test_native_installers.py: 2/10 disabled
+    # tests/test_install/test_native_installers.py: 4/16 disabled
     "test_bash_native_installer_supports_persistent_docker_lifecycle"
     "test_bash_native_wrapper_supports_opencode"
+    "test_bash_persistent_removal_reports_docker_failures"
+    "test_bash_wrapper_forwards_do_not_track"
 
-    # tests/test_install/test_runtime.py: 1/66 disabled
+    # tests/test_install/test_runtime.py: 1/91 disabled
     "test_runtime_start_lock_blocks_another_process"
 
     # tests/test_install/test_supervisors.py: 1/67 disabled
@@ -226,6 +234,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_pre_push_runs_ci_precheck_when_a_push_mixes_a_delete_and_an_update"
     "test_pre_push_skips_ci_precheck_for_a_delete_only_push"
 
+    # tests/test_openai_codex_ws_lifecycle.py: 1/64 disabled
+    # Concurrent patch.dict(sys.modules, ...) calls race across awaits and leak a stub websockets module.
+    "test_many_concurrent_sessions_cleanly_drained"
+
     # tests/test_package_init_lazy.py: 1/13 disabled
     "test_dynamic_detector_import_skips_optional_ml_dependencies"
 
@@ -235,14 +247,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_official_resets_a_captured_third_party_upstream"
     "test_switching_provider_recaptures"
 
-    # tests/test_proxy_scalability.py: 1/18 disabled
+    # tests/test_proxy_scalability.py: 1/19 disabled
     "test_run_server_uses_selector_loop_on_windows"
 
+    # tests/test_release_workflows.py: 1/64 disabled
+    # Runs git ls-files on the unpacked tarball, which is not a git checkout.
+    "test_metadata_sync_allowlist_covers_what_version_sync_writes"
+
     # tests/test_stateless_no_disk.py: 1/14 disabled
     # CliRunner enters proxy dependency startup before observing the environment flag.
     "test_cli_stateless_flag_exports_env_for_children"
 
-    # tests/test_transforms_tabular.py: 1/79 disabled
+    # tests/test_token_counting_accuracy_eval.py: 1/3 disabled
+    # The subprocess replaces the environment, losing Nix's PYTHONPATH.
+    "test_cli_offline_cold_cache_exports_no_accuracy"
+
+    # tests/test_transforms_tabular.py: 1/97 disabled
     # Wall-clock scaling is sensitive to sandbox scheduling and system load.
     "test_parse_csv_trims_a_large_blank_prefix_in_linear_time"
 
@@ -261,7 +281,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # tests/test_memory/test_embedder_mps_serialization.py: 1/4 disabled
     "test_cpu_uses_dedicated_thread_capped_executor"
 
-    # tests/test_memory/test_hierarchical.py: 4/43 disabled
+    # tests/test_memory/test_hierarchical.py: 4/44 disabled
     # test_embed_batch also matches test_embed_batch_uses_batched_onnx_inference.
     "test_embed_batch"
     "test_embed_single"
@@ -300,7 +320,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # This test is also sensitive to Darwin sandbox scheduling latency.
     "test_single_cache_miss_deadline_starts_before_kompress_load"
 
-    # tests/test_corporate_tls.py: 3/32 disabled
+    # tests/test_corporate_tls.py: 3/36 disabled
     # truststore's macOS certificate verification is unavailable in the sandbox (OSStatus -26276).
     "test_default_policy_plus_corporate_root_succeeds"
     "test_doctor_endpoint_probe_reports_vendor"
@@ -323,12 +343,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_remove_uds_path_is_socket_only"
     "test_run_server_binds_the_socket_instead_of_a_port"
     "test_run_server_removes_the_socket_on_exit"
+
+    # tests/test_transforms/test_smart_crusher_audit_safe.py: 1/38 disabled
+    # Darwin's CPython _json parser does not raise RecursionError at depth 100_000.
+    "test_crush_returns_the_input_when_protected_rows_are_too_deep_to_scan"
   ];
 
   disabledTestPaths = [
     # This subprocess replaces PYTHONPATH, losing Nix's dependencies.
     "tests/test_cache_optimizer_example_cleanup.py"
 
+    # Rust Magika classifies these numbered Markdown guides with fenced Python blocks as code_aware.
+    "tests/test_content_router_code_view.py::test_whole_markdown_file_with_bare_fenced_example_stays_text[rust]"
+    "tests/test_content_router_code_view.py::test_plain_nl_markdown_with_unnumbered_blank_lines_stays_text[rust]"
+
     # These subprocesses replace PATH with FHS directories absent in the sandbox.
     "tests/test_security_workflow_gitleaks.py"
 
@@ -340,8 +368,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     with python3Packages;
     [
       cryptography
+      fakeredis
       gitMinimal
       hnswlib
+      jsonschema
       langchain-ollama
       ollama
       pytest-asyncio
@@ -354,6 +384,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       xlwt
       writableTmpDirAsHomeHook
     ]
+    ++ python3Packages.fakeredis.optional-dependencies.lua
     ++ bundledTools
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.adv_cmds.ps ];
 
diff --git a/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch b/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
index ea0d679ad07e..be794ab6bf82 100644
--- a/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
+++ b/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
@@ -1,8 +1,7 @@
 diff --git a/tests/conftest.py b/tests/conftest.py
-index dcfa730c..288449fb 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -149,9 +149,20 @@ def _ccr_store_path(tmp_path_factory):
+@@ -191,9 +191,20 @@ def _session_workspace_dir(tmp_path_factory):
  
  
  @pytest.fixture(autouse=True)
diff --git a/pkgs/by-name/he/headroom/restore-cli-main-before-offline-check.patch b/pkgs/by-name/he/headroom/restore-cli-main-before-offline-check.patch
index 8fee7e50b23e..31c400b690c7 100644
--- a/pkgs/by-name/he/headroom/restore-cli-main-before-offline-check.patch
+++ b/pkgs/by-name/he/headroom/restore-cli-main-before-offline-check.patch
@@ -1,9 +1,8 @@
 diff --git a/tests/conftest.py b/tests/conftest.py
-index f1de45cf..48a08e7c 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -19,6 +19,21 @@ import pytest
- from tests._skip_helpers import external_model_skip_reason
+@@ -65,6 +65,21 @@ def gemini_request():
+     )
  
  
 +@pytest.fixture(autouse=True)
@@ -22,5 +21,5 @@ index f1de45cf..48a08e7c 100644
 +
 +
  @pytest.fixture(autouse=True)
- def _undo_process_trust_injection():
-     """Undo ``truststore.inject_into_ssl()`` after any test that triggered it.
+ def _fresh_upstream_resolver(monkeypatch):
+     """Give each test its own upstream-name memory and an unbound client.
