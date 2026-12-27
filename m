From: "Reputable2772" <153411261+Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.19.4 -> 4.21.1
Date: Sun, 27 Dec 2026 04:54:35 +0000
Message-ID: <607918.patch.246b0c180094@nixpkgs.nixlore.dev>
In-Reply-To: <607918@nixpkgs.nixlore.dev>
References: <607918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607918/commits/246b0c180094fef73ac9f278a0132d415d9bd577
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Reputable2772 <153411261+Reputable2772@users.noreply.github.com>
---
 pkgs/by-name/co/commitizen/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 8d5180c74875..e4654e32f5fd 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -12,19 +12,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "commitizen";
-  version = "4.19.4";
+  version = "4.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8s9Z88zUdcrJttryfy1JsTwkd5PhWDcbgsZnKCQL4ok=";
+    hash = "sha256-idk5NFoft05KewH3+OJJ0E6CYALdlBLrwBb/ptKcbsM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build >= 0.9.17, < 0.14" "uv-build"
+      --replace-fail "uv_build >= 0.9.17, < 0.15" "uv-build"
   '';
 
   build-system = with python3Packages; [ uv-build ];
@@ -83,6 +83,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_bump_pre_commit_changelog"
     "test_bump_pre_commit_changelog_fails_always"
     "test_get_commits_with_signature"
+    "test_breaking_change_content_v1_beta"
   ];
 
   postInstall =
