From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] fermyon-spin: 4.3.1 -> 4.4.0
Date: Sat, 21 Nov 2026 12:32:23 +0000
Message-ID: <591265.patch.ee46d636b003@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/ee46d636b003bedeccdf8f0a9db26a49707d025d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 02bbaa568d8b..011f736fc797 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fermyon-spin";
-  version = "4.3.1";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "spinframework";
     repo = "spin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0JuwwYK+kkbZdtXsDTlDuFQ/B3KCiy/Bk2FTi5Ob9R4=";
+    hash = "sha256-9TXY0pb97R+/gyHPDHUr087kRROYpWwH3fHDFMyWr1Q=";
   };
 
-  cargoHash = "sha256-bX9vMrGsvFTtIVF+tcSmGHcOenAywxImAzkATRa0J5Q=";
+  cargoHash = "sha256-20LpqI4DzlW2bzfIcYneLNTT61O29q5hx4K5dicZEbc=";
 
   nativeBuildInputs = [
     pkg-config
@@ -48,9 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # The update bot handles this automatically. For doing it manually:
     # curl -s https://api.github.com/repos/spinframework/spin/commits/v${finalAttrs.version} | jq '{ sha: .sha[0:8], date: .commit.committer.date[0:10], ts: .commit.committer.date }'
-    VERGEN_GIT_SHA = "33fa0148";
-    VERGEN_GIT_COMMIT_DATE = "2026-12-07";
-    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-12-07T17:17:50Z";
+    VERGEN_GIT_SHA = "87e239c5";
+    VERGEN_GIT_COMMIT_DATE = "2026-12-16";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-12-16T19:30:56Z";
     VERGEN_GIT_BRANCH = "main";
   }
   // lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.buildPlatform.isLinux) {
