From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-26.05] meilisearch: 1.43.1 -> 1.60.1
Date: Thu, 17 Dec 2026 20:53:38 +0000
Message-ID: <603922.patch.de0aa75f0e47@nixpkgs.nixlore.dev>
In-Reply-To: <603922@nixpkgs.nixlore.dev>
References: <603922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603922/commits/de0aa75f0e47126e3e0aedae7f3a682ed0f465a7
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following security issues resolved by backport:

Resolves: https://github.com/NixOS/nixpkgs/issues/603722
Resolves: https://github.com/NixOS/nixpkgs/issues/599291
Resolves: https://github.com/NixOS/nixpkgs/issues/590436

(cherry picked from commit 1c0958ab85b320eaf7ed5123641acb7e1e044a06)

Not-cherry-picked-because: 1.60.1 requires newer rust compiler
---
 pkgs/by-name/me/meilisearch/package.nix | 34 +++++++++++++++++++++----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 75b01b1a675f..6d7cd5379385 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -1,25 +1,49 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_98,
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
 }:
-
+let
+  rustPlatform = rustPackages_1_98.rustPlatform;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meilisearch";
-  version = "1.43.1";
+  version = "1.60.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "meilisearch";
     repo = "meilisearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f8iz8qSIj5dJMPstUm0CbYOkPpZ2IIpIYbkVm+4F8V8=";
+
+    # Store Git commit information used by the build script that won't be
+    # available once the .git directory is deleted.
+    forceFetchGit = true;
+    postCheckout = ''
+      (
+          cd "$out"
+          hash="$(git rev-parse HEAD)"
+          message="$(git log -1 --pretty=format:%B)"
+          timestamp="$(git log -1 --pretty=format:%cI)"
+          describe="$(git describe --always --tags)"
+          printf 'declare -x %s=%q\n' \
+                  VERGEN_GIT_SHA "$hash" \
+                  VERGEN_GIT_COMMIT_MESSAGE "$message" \
+                  VERGEN_GIT_COMMIT_TIMESTAMP "$timestamp" \
+                  VERGEN_GIT_DESCRIBE "$describe" |
+              tee build-env
+      )
+    '';
+
+    hash = "sha256-x86TZbyLVEuXJD4IbT5vOHToeXiWz2Rk5slwBpawrG8=";
   };
 
   cargoBuildFlags = [ "--package=meilisearch" ];
 
-  cargoHash = "sha256-NB25eziZQCzVgtD+uCqJM3wTVrPGnhm58R0S2zfqqAE=";
+  cargoHash = "sha256-gIpi7JAo+gvbvPvbF/w34UDi1MP8NXhxSk+WwvWv1pE=";
 
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;
