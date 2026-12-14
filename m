From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.devpi-web: 5.1.1 -> 5.2.0
Date: Mon, 14 Dec 2026 16:26:00 +0000
Message-ID: <602380.patch.dca8bc03d27f@nixpkgs.nixlore.dev>
In-Reply-To: <602380@nixpkgs.nixlore.dev>
References: <602380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602380/commits/dca8bc03d27f0d5e667b8b05f720c0d357b3d3e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove no longer used `tomli` dependency.

Disable `test_markdown_description_with_content_type`, because it is
broken upstream: https://github.com/devpi/devpi/issues/1136

(cherry picked from commit df85bb2b3cc403d47ff0373e2a6b861773220980)
---
 .../python-modules/devpi-web/default.nix      | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
index a1b5d1f08b8c..019331036e6b 100644
--- a/pkgs/development/python-modules/devpi-web/default.nix
+++ b/pkgs/development/python-modules/devpi-web/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
 
   # dependencies
   attrs,
@@ -17,7 +17,6 @@
   pyramid-chameleon,
   readme-renderer,
   setuptools,
-  tomli,
   whoosh,
 
   # tests
@@ -29,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-web";
-  version = "5.1.1";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "web-${finalAttrs.version}";
-    hash = "sha256-PEQZlQIM8WVmF8d3LBKoVrFoIwdf0FY85p4jpoPQyyg=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/web";
@@ -59,7 +58,6 @@ buildPythonPackage (finalAttrs: {
     pyramid
     pyramid-chameleon
     readme-renderer
-    tomli
     whoosh
   ]
   ++ readme-renderer.optional-dependencies.md;
@@ -71,21 +69,24 @@ buildPythonPackage (finalAttrs: {
     webtest
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # https://github.com/devpi/devpi/issues/1136
+    "test_markdown_description_with_content_type"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/devpi/devpi/issues/1114
     "test_dont_index_deleted_mirror"
   ];
 
   pythonImportsCheck = [ "devpi_web" ];
 
-  # devpi uses a monorepo for server, common, client and web
-  passthru = {
-    # bulk updater selects wrong tag
-    skipBulkUpdate = true;
-    updateScript = gitUpdater {
-      # devpi uses a monorepo for server, common, client and web
-      rev-prefix = "web-";
-    };
+  passthru.skipBulkUpdate = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "web-[0-9.]+"
+    ];
   };
 
   meta = {
