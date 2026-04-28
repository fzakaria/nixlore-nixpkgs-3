From: "Paul Fariello" <paul@fariello.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mempalace: run upstream tests
Date: Tue, 28 Apr 2026 10:46:02 +0000
Message-ID: <514385.patch.6b55361c9327@nixpkgs.nixlore.dev>
In-Reply-To: <514385@nixpkgs.nixlore.dev>
References: <514385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514385/commits/6b55361c93270a13c3ba51a9518a974a5fd5f6fb
X-GitHub-Login: paulfariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-sonnet-5-5
---
 .../python-modules/mempalace/default.nix      | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/pkgs/development/python-modules/mempalace/default.nix b/pkgs/development/python-modules/mempalace/default.nix
index 12266d5f0b17..b494447d3e2b 100644
--- a/pkgs/development/python-modules/mempalace/default.nix
+++ b/pkgs/development/python-modules/mempalace/default.nix
@@ -2,6 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  writableTmpDirAsHomeHook,
+  bash,
+  git,
 
   # build-system
   hatchling,
@@ -13,6 +16,14 @@
   python-dateutil,
   pyyaml,
   tokenizers,
+
+  # tests
+  hypothesis,
+  pillow,
+  psutil,
+  pytest-xdist,
+  pytestCheckHook,
+  scipy,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +50,70 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mempalace" ];
 
+  preCheck = ''
+    # mempalace drops every PYTHONPATH entry from sys.path on import, which
+    # removes all dependencies from the test environment. The tests import the
+    # source tree (pythonpath = ["."]), so patching it does not alter the
+    # installed package.
+    substituteInPlace mempalace/__init__.py \
+      --replace-fail 'leaked = os.environ.get("PYTHONPATH", None)' 'leaked = None'
+  '';
+
+  nativeCheckInputs = [
+    bash
+    git
+    hypothesis
+    pillow
+    psutil
+    pytest-xdist
+    pytestCheckHook
+    scipy
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Require network access to download the embedding model
+    "test_an_interrupted_move_keeps_the_closet_copy_until_the_aaak_copy_is_stored"
+    "test_a_failed_write_keeps_the_previous_entries"
+    "test_minilm_embeds_a_bare_string_as_one_vector"
+  ];
+
+  disabledTestPaths = [
+    # Needs the coverage module and is only relevant to upstream's CI
+    "tests/test_coverage_gate.py"
+    # Timing budget, flaky in the build sandbox
+    "tests/benchmarks/test_performance_budgets.py"
+
+    # Spawn python in isolated mode or with a scrubbed environment, which
+    # drops the PYTHONPATH that provides every dependency in the Nix build
+    "tests/mcp/test_protocol.py"
+    "tests/mcp/test_stale_library.py"
+    "tests/test_antigravity_hooks_shell.py"
+    "tests/test_cli.py"
+    "tests/test_closet_llm.py"
+    "tests/test_embeddinggemma2_chroma_warning.py"
+    "tests/test_hook_resolver.py"
+    "tests/test_hooks_bash_compat.py"
+    "tests/test_hooks_shell.py"
+    "tests/test_init.py"
+    "tests/test_kg_path.py"
+    "tests/test_mcp_light_server.py"
+    "tests/test_mcp_server_eof.py"
+    "tests/test_mcp_server_package.py"
+    "tests/test_mcp_stdio_protection.py"
+    "tests/test_mine_hub_include_ignored.py"
+    "tests/test_mine_hub_include_subagents.py"
+    "tests/test_non_regular_file_guards.py"
+    "tests/test_proc_safe_child.py"
+    "tests/test_repair_encoding_cli.py"
+    "tests/test_revision_write_failures.py"
+    "tests/test_rooms_journal_members.py"
+    "tests/test_rooms_pending_snapshot_contract.py"
+    "tests/test_serve.py"
+    "tests/test_sqlite_exact_backend.py"
+    "tests/test_wing_split_plan_pin.py"
+  ];
+
   meta = with lib; {
     description = "Give your AI a memory — mine projects and conversations into a searchable palace";
     homepage = "https://github.com/MemPalace/mempalace";
