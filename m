From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js_3: 3.6.1 -> 3.10.1
Date: Fri, 18 Dec 2026 23:02:35 +0000
Message-ID: <604439.patch.26821a01016b@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/26821a01016be1dc0b78eae1a11373e16f441312
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js_3/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-js_3/package.nix b/pkgs/by-name/wi/wiki-js_3/package.nix
index b889a529ab2b..d95d02da264d 100644
--- a/pkgs/by-name/wi/wiki-js_3/package.nix
+++ b/pkgs/by-name/wi/wiki-js_3/package.nix
@@ -8,8 +8,8 @@
   buildNpmPackage,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  pname = "wiki-js_3";
-  version = "3.6.1";
+  pname = "wiki-js";
+  version = "3.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "requarks";
     repo = "wiki";
     rev = finalAttrs.version;
-    hash = "sha256-6FUOG53t1Q18fCNCLg7vBrhBop44ypC5sOzPAcIQ+Cs=";
+    hash = "sha256-67E+80cG4elCpgCJHCMhvxC+3De66MCqO2Vj7s625KY=";
 
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} -r $out/frontend/package-lock.json
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-frontend";
     sourceRoot = "${finalAttrs.src.name}/frontend";
-    npmDepsHash = "sha256-+l8UgBaRgs4p26HXDNClX4t5P1jEBZWLR+ofXVF3LYA=";
+    npmDepsHash = "sha256-bu4z5vUEiVp1sosdrQQJ+8LtCdMXTROLWUX7Av7bSSU=";
 
     dontNpmInstall = true;
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-blocks";
     sourceRoot = "${finalAttrs.src.name}/blocks";
-    npmDepsHash = "sha256-0aBGfzuWBuLcVC5bvx7pJzPMpxH5DvS3Gdm69JHZBoo=";
+    npmDepsHash = "sha256-6dWJiY/v/7WrJM8WILtqnLSYHtrG37pvPO+0ng4FskE=";
 
     dontNpmInstall = true;
     npmBuildFlags = [
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-backend";
     sourceRoot = "${finalAttrs.src.name}/backend";
-    npmDepsHash = "sha256-lvHbAMLWuGQSEAw0pxP1Xs7niFkeq0iEbGQxEAbXkMA=";
+    npmDepsHash = "sha256-pZuxvv62SeVwwRu7jWxyL+ST8rGffF0vYvexkSMPh7E=";
 
     dontNpmBuild = true;
 
@@ -81,7 +81,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = { inherit (nixosTests.wiki-js) v3; };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+        "--subpackage"
+        "backend"
+        "--subpackage"
+        "blocks"
+      ];
+    };
   };
 
   meta = {
