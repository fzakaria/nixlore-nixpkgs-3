From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/92] [Backport release-26.05] meilisearch: 1.58.0 -> 1.60.1
Date: Fri, 18 Dec 2026 20:42:46 +0000
Message-ID: <604396.patch.f732b2b15571@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/f732b2b155713398934ee6231a5dd059393fd5e4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following security issues resolved by backport:

Resolves: https://github.com/NixOS/nixpkgs/issues/603722
Resolves: https://github.com/NixOS/nixpkgs/issues/599291
Resolves: https://github.com/NixOS/nixpkgs/issues/590436

(cherry picked from commit 1c0958ab85b320eaf7ed5123641acb7e1e044a06)
---
 pkgs/by-name/me/meilisearch/package.nix | 28 ++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 9578708fad34..06729a46781f 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -11,18 +11,40 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meilisearch";
-  version = "1.58.0";
+  version = "1.60.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "meilisearch";
     repo = "meilisearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tkdrlm7JqRVcYpmNsbCw4esSqkbWVCSe6PwgevXzWK8=";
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
 
-  cargoHash = "sha256-Wua43qaoKmGwYm58vA+r20hftdmF7rj5TDMZW+d8dNg=";
+  cargoHash = "sha256-gIpi7JAo+gvbvPvbF/w34UDi1MP8NXhxSk+WwvWv1pE=";
 
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;
