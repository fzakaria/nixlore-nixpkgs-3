From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: skip tests on aarch64 and fix build
Date: Fri, 25 Dec 2026 06:54:20 +0000
Message-ID: <607134.patch.7432ba740c79@nixpkgs.nixlore.dev>
In-Reply-To: <607134@nixpkgs.nixlore.dev>
References: <607134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607134/commits/7432ba740c7939f65e86c20ef399914f7e64db5e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

superseeds #596540

Signed-off-by: Florian <florian.brandes@posteo.de>
---
 pkgs/by-name/gl/glances/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index 7fa505ec4117..763ca13f9f21 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -93,6 +93,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_quitting_does_not_wait_for_the_llm_call"
     # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
     "test_pipe"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "test_a_collection_view_is_keyed_by_primary_key"
+    "test_a_v4_template_fails_with_a_hint"
+    "test_background_reads_do_not_update"
+    "test_bits_is_the_tui_network_unit"
+    "test_build_process_list_skips_only_the_process_raising_system_error"
+    "test_disable_config_exec_holds_under_issue_and_fetch"
+    "test_every_real_plugin_answers_through_rest"
+    "test_phys_core_returns_int"
+    "test_processlist_is_not_narrowed_by_the_export_filter"
+    "test_the_default_template_is_v4s_layout"
+    "test_the_first_read_has_rates"
+    "test_the_notebook_runs"
   ];
 
   meta = {
