From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: skip tests broken by libgit2 1.9.8
Date: Fri, 01 Jan 2027 16:01:40 +0000
Message-ID: <610203.patch.6437d04ba99a@nixpkgs.nixlore.dev>
In-Reply-To: <610203@nixpkgs.nixlore.dev>
References: <610203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610203/commits/6437d04ba99a6d5a9ca4a53c90533761c7218b36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f888dac2ee8c3f0f1268f6d20f086971a610b58e)
---
 pkgs/by-name/gr/gradient/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 0ac7960b9dbd..cba8f845e0ee 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -93,6 +93,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "only_the_root_carries_its_licenses"
         "test_random_action_sequences_on_random_derivation_graphs_preserve_scheduler_invariants_and_finish_evaluation"
         "sums_rollup_rows_per_label_and_bucket_for_requested_metric_and_granularity_within_window"
+        # Tests can pass only with libgit2 behavior before 1.9.8. Remove in next release.
+        "a_symlink_copy_with_mode_lines_is_refused_and_without_mode_lines_yields_the_link_target_as_a_regular_file"
+        "a_symlink_edit_without_mode_lines_yields_only_the_literal_patch_text"
       ]
     })"
   ];
