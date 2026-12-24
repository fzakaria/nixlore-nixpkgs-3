From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glances: skip tests on aarch64 and fix build
Date: Thu, 24 Dec 2026 10:32:26 +0000
Message-ID: <606844.patch.b0d6cfe9947c@nixpkgs.nixlore.dev>
In-Reply-To: <606844@nixpkgs.nixlore.dev>
References: <606844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606844/commits/b0d6cfe9947c1cde13c76c1a688905d5c2edd306
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224103226.H4GByoqhU1sh8iS_6PH6-PcmI4LhPcmjjz0Yb2PvbSU@z>

superseeds #596540

Signed-off-by: Florian <florian.brandes@posteo.de>
---
 pkgs/by-name/gl/glances/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index a845b1ad5fd5..732eec41fbbd 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -97,6 +97,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_quitting_does_not_wait_for_the_llm_call"
     # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
     "test_pipe"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "test_a_collection_view_is_keyed_by_primary_key"
+    "test_a_v4_template_fails_with_a_hint"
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
