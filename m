From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] devpi-server: 6.20.3 -> 6.21.0
Date: Mon, 14 Dec 2026 16:25:59 +0000
Message-ID: <602380.patch.9fe6d63b19ea@nixpkgs.nixlore.dev>
In-Reply-To: <602380@nixpkgs.nixlore.dev>
References: <602380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602380/commits/9fe6d63b19eaf2f2c34f9784ad4b7dbb1773b62a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new dependencies from upstream: `lazy`, `legacy-cgi` and `ruamel-yaml`.
Remove unnecessary test exclusions.

(cherry picked from commit e383ea7ee2746a79ce9d355e6201785bf1aa68b1)
---
 pkgs/by-name/de/devpi-server/unwrapped.nix | 31 ++++++++++------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index 8034bed06763..5142ef897f38 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -15,6 +15,8 @@
   execnet,
   httpx,
   itsdangerous,
+  lazy,
+  legacy-cgi,
   packaging,
   packaging-legacy,
   passlib,
@@ -23,6 +25,7 @@
   py,
   pyramid,
   repoze-lru,
+  ruamel-yaml,
   strictyaml,
   waitress,
 
@@ -35,21 +38,21 @@
 
   # passthru
   devpi-server,
-  gitUpdater,
   nixosTests,
+  nix-update-script,
   testers,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-server";
-  version = "6.20.3";
+  version = "6.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "server-${finalAttrs.version}";
-    hash = "sha256-6OoINJu8DoDCZzu/umdINH0UQXh19pQ2e6XQjJpdAYc=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   postPatch = ''
@@ -69,6 +72,8 @@ buildPythonPackage (finalAttrs: {
     execnet
     httpx
     itsdangerous
+    lazy
+    legacy-cgi
     packaging
     packaging-legacy
     passlib
@@ -77,6 +82,7 @@ buildPythonPackage (finalAttrs: {
     py
     pyramid
     repoze-lru
+    ruamel-yaml
     setuptools_80
     strictyaml
     waitress
@@ -109,22 +115,11 @@ buildPythonPackage (finalAttrs: {
     "./test_devpi_server"
   ];
 
-  disabledTestPaths = [
-    "test_devpi_server/test_nginx_replica.py"
-    "test_devpi_server/test_streaming_nginx.py"
-    "test_devpi_server/test_streaming_replica_nginx.py"
-  ];
-
-  disabledTests = [
-    "test_fetch_later_deleted" # incompatible with newer pytest
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "devpi_server" ];
 
   passthru = {
-    # bulk updater uses wrong tag
     skipBulkUpdate = true;
     tests = {
       devpi-server = nixosTests.devpi-server;
@@ -132,9 +127,11 @@ buildPythonPackage (finalAttrs: {
         package = devpi-server;
       };
     };
-    # devpi uses a monorepo for server, common, client and web
-    updateScript = gitUpdater {
-      rev-prefix = "server-";
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "server-[0-9.]+"
+      ];
     };
   };
 
