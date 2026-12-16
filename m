From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: 4.3.0 -> 4.3.1
Date: Wed, 16 Dec 2026 15:48:42 +0000
Message-ID: <603244.patch.59d0f43ce89f@nixpkgs.nixlore.dev>
In-Reply-To: <603244@nixpkgs.nixlore.dev>
References: <603244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603244/commits/59d0f43ce89f28953ee876255b8cb2d8f6cff884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 8e8bebca42ae..02bbaa568d8b 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fermyon-spin";
-  version = "4.3.0";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "spinframework";
     repo = "spin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hn7NjgLF+66vsUmoZO5+YqXCkL5Aw2Ip7QJ4umoVJCs=";
+    hash = "sha256-0JuwwYK+kkbZdtXsDTlDuFQ/B3KCiy/Bk2FTi5Ob9R4=";
   };
 
-  cargoHash = "sha256-SRqY0eoakW5LN8ZvJXeKBvxbFaZ6ovLg61joFS15Zgo=";
+  cargoHash = "sha256-bX9vMrGsvFTtIVF+tcSmGHcOenAywxImAzkATRa0J5Q=";
 
   nativeBuildInputs = [
     pkg-config
@@ -48,9 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # The update bot handles this automatically. For doing it manually:
     # curl -s https://api.github.com/repos/spinframework/spin/commits/v${finalAttrs.version} | jq '{ sha: .sha[0:8], date: .commit.committer.date[0:10], ts: .commit.committer.date }'
-    VERGEN_GIT_SHA = "83b512fd";
-    VERGEN_GIT_COMMIT_DATE = "2026-11-05";
-    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-11-05T17:34:07Z";
+    VERGEN_GIT_SHA = "33fa0148";
+    VERGEN_GIT_COMMIT_DATE = "2026-12-07";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-12-07T17:17:50Z";
     VERGEN_GIT_BRANCH = "main";
   }
   // lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.buildPlatform.isLinux) {
