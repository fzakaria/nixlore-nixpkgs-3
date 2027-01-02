From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dispatcharr: 0.34.1 -> 0.35.1
Date: Sat, 02 Jan 2027 13:05:13 +0000
Message-ID: <610543.patch.f296c027cddc@nixpkgs.nixlore.dev>
In-Reply-To: <610543@nixpkgs.nixlore.dev>
References: <610543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610543/commits/f296c027cddc253a97a5cf57fb26297a4f1f1b55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dispatcharr/frontend.nix | 2 +-
 pkgs/by-name/di/dispatcharr/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dispatcharr/frontend.nix b/pkgs/by-name/di/dispatcharr/frontend.nix
index 7c8885404686..429a6e62e6b1 100644
--- a/pkgs/by-name/di/dispatcharr/frontend.nix
+++ b/pkgs/by-name/di/dispatcharr/frontend.nix
@@ -12,7 +12,7 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/frontend";
 
-  npmDepsHash = "sha256-yQqG1zEJSz9Dz07HSyzL3vf2aDCbXYdX6vaX2lgLVrw=";
+  npmDepsHash = "sha256-aMMG81Dsrnu8ykxQrQKEzQUu9KU4IrnbSEjQVLSN2RY=";
   npmDepsFetcherVersion = 2;
   # webworkify-webpack (via mpegts.js) is a git dependency without a lockfile.
   forceGitDeps = true;
diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
index 404ae69587cf..15e9732d3ec8 100644
--- a/pkgs/by-name/di/dispatcharr/package.nix
+++ b/pkgs/by-name/di/dispatcharr/package.nix
@@ -35,14 +35,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "dispatcharr";
-  version = "0.34.1";
+  version = "0.35.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Dispatcharr";
     repo = "Dispatcharr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hOAzNLMFHAI2HSRZ5q2ogoc+FkAK4s1kYKjuV1NUd+0=";
+    hash = "sha256-1abRp2w9qGV0GTZHvgxe0d9GNhBjZYWi4ams3hDaNh4=";
   };
 
   postPatch = ''
