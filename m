From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiki-js_3: 3.6.1 -> 3.10.1
Date: Fri, 18 Dec 2026 23:02:35 +0000
Message-ID: <604439.patch.121101f2bfb9@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/121101f2bfb9307e164acd22510efeddbc2d66b5
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218230235.7zh_3Cssp76u80dP15hj4PZ5CWhRi9wQq9JK6dbz_d8@z>

---
 pkgs/by-name/wi/wiki-js_3/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-js_3/package.nix b/pkgs/by-name/wi/wiki-js_3/package.nix
index b889a529ab2b..c06fdf246538 100644
--- a/pkgs/by-name/wi/wiki-js_3/package.nix
+++ b/pkgs/by-name/wi/wiki-js_3/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiki-js_3";
-  version = "3.6.1";
+  version = "3.10.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "requarks";
     repo = "wiki";
     rev = finalAttrs.version;
-    hash = "sha256-6FUOG53t1Q18fCNCLg7vBrhBop44ypC5sOzPAcIQ+Cs=";
+    hash = "sha256-ijveyo4SDVfGbMX8GlMjDloCif9J881kOZHddWFa0Ps=";
 
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} -r $out/frontend/package-lock.json
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-frontend";
     sourceRoot = "${finalAttrs.src.name}/frontend";
-    npmDepsHash = "sha256-+l8UgBaRgs4p26HXDNClX4t5P1jEBZWLR+ofXVF3LYA=";
+    npmDepsHash = "sha256-FhgnfLV+OIs1ARt6lBfWjw5bmJjddYg2GoKHo/6WGYs=";
 
     dontNpmInstall = true;
 
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-backend";
     sourceRoot = "${finalAttrs.src.name}/backend";
-    npmDepsHash = "sha256-lvHbAMLWuGQSEAw0pxP1Xs7niFkeq0iEbGQxEAbXkMA=";
+    npmDepsHash = "sha256-FhgnfLV+OIs1ARt6lBfWjw5bmJjddYg2GoKHo/6WGYs=";
 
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
