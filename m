From: "Rob Cieri" <robertcieri2017@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glab-tui: remove unnecessary test skips and patch mock scripts
Date: Sun, 06 Dec 2026 02:24:20 +0000
Message-ID: <598174.patch.b06517c9d3b0@nixpkgs.nixlore.dev>
In-Reply-To: <598174@nixpkgs.nixlore.dev>
References: <598174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598174/commits/b06517c9d3b07901981188b695a3299d38e55ab0
X-GitHub-Login: rcieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab-tui/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gl/glab-tui/package.nix b/pkgs/by-name/gl/glab-tui/package.nix
index 7c57bbf8c6f4..36a16ec8963b 100644
--- a/pkgs/by-name/gl/glab-tui/package.nix
+++ b/pkgs/by-name/gl/glab-tui/package.nix
@@ -32,6 +32,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     git
   ];
 
+  postPatch = ''
+    chmod +x tests/mocks/*
+    patchShebangs tests/mocks
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/glab-tui \
       --prefix PATH : ${
@@ -59,14 +64,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=pagination::test_pagination_single_item"
     "--skip=pagination::test_pagination_small_limit"
     "--skip=pagination::test_pagination_zero"
-    # Tests that require network access, a writable HOME, or git/sh subprocesses unavailable in the Nix sandbox
-    "--skip=backend::gh::tests::local_pr_diff_fetches_missing_commits_without_touching_the_clone"
-    "--skip=backend::logged_command::tests::rerun_of_a_failing_call_reports_its_stderr"
-    "--skip=backend::logged_command::tests::rerun_of_a_large_output_keeps_the_logged_prefix_and_marks_it_truncated"
-    "--skip=backend::logged_command::tests::rerun_replays_arguments_and_stdin_and_records_the_output"
-    "--skip=handlers::overlays::selector::tests::switching_repository_marks_cached_branches_and_environments_restored"
-    "--skip=handlers::overlays::selector::tests::switching_repository_onto_a_cached_branches_tab_shows_it_without_loading"
-    "--skip=utils::cache::tests::test_get_available_groups_derives_from_cache_repos"
   ];
 
   doInstallCheck = true;
