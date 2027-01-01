From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: fix build error with "deprecated" dependency version requirement
Date: Fri, 01 Jan 2027 08:57:29 +0000
Message-ID: <610083.patch.e69115ef97b6@nixpkgs.nixlore.dev>
In-Reply-To: <610083@nixpkgs.nixlore.dev>
References: <610083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610083/commits/e69115ef97b6e8fb596b7f171e8d7aeedd63b7f3
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 8d5180c74875..ab58bc4db780 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -31,6 +31,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  pythonRelaxDeps = [
+    # upstream requires <2, nixpkgs has 3.x
+    "deprecated"
+  ];
+
   dependencies = with python3Packages; [
     argcomplete
     charset-normalizer
@@ -74,8 +79,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     git init .
   '';
 
-  # NB: These tests require complex GnuPG setup
   disabledTests = [
+    # NB: These tests require complex GnuPG setup
     "test_bump_minor_increment_signed"
     "test_bump_minor_increment_signed_config_file"
     "test_bump_on_git_with_hooks_no_verify_enabled"
@@ -83,6 +88,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_bump_pre_commit_changelog"
     "test_bump_pre_commit_changelog_fails_always"
     "test_get_commits_with_signature"
+    # expected snapshot files are missing from the source
+    "test_breaking_change_content_v1_beta"
   ];
 
   postInstall =
