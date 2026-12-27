From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: fix build
Date: Sun, 27 Dec 2026 04:00:47 +0000
Message-ID: <607888.patch.cb6a8e1dd889@nixpkgs.nixlore.dev>
In-Reply-To: <607888@nixpkgs.nixlore.dev>
References: <607888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607888/commits/cb6a8e1dd88902066dda86213c0e12e0f0cadd34
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/co/commitizen/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 8d5180c74875..bc248defe7e5 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -29,6 +29,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ uv-build ];
 
+  pythonRelaxDeps = [ "deprecated" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   dependencies = with python3Packages; [
@@ -70,8 +72,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "commitizen" ];
 
   # The tests require a functional git installation
+  # Newer pytest-regressions names snapshots after the parameter ID instead of its value
   preCheck = ''
     git init .
+    ln -s test_breaking_change_content_v1_beta_feat_users___email_pattern_corrected_n_nBREAKING_CHANGE__migrate_by_renaming_user_to_users_n_nfooter_content_.md \
+      tests/commands/test_changelog_command/test_breaking_change_content_v1_beta_commit_message0_.md
+    ln -s test_breaking_change_content_v1_beta_feat_users___email_pattern_corrected_n_nbody_content_n_nBREAKING_CHANGE__migrate_by_renaming_user_to_users_.md \
+      tests/commands/test_changelog_command/test_breaking_change_content_v1_beta_commit_message1_.md
   '';
 
   # NB: These tests require complex GnuPG setup
