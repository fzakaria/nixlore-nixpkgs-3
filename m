From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] devpi-client: 7.2.1 -> 7.3.0
Date: Mon, 14 Dec 2026 16:26:01 +0000
Message-ID: <602380.patch.4711004d14b1@nixpkgs.nixlore.dev>
In-Reply-To: <602380@nixpkgs.nixlore.dev>
References: <602380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602380/commits/4711004d14b159358bdc24ea4b87892a9fe15ebf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 47981bd86a8032976f55375a6d41ff7345ce4640)
---
 pkgs/by-name/de/devpi-client/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 53a5aa3efc43..166788380da1 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "devpi-client";
-  version = "7.2.1";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "client-${finalAttrs.version}";
-    hash = "sha256-rAku3oHcmzFNA/MP/64382gCTgqopwjjy4S4HTEFZiY=";
+    hash = "sha256-7uYHkrACVRaSqhCflbN3TrGtAnw7ifdkiiLnuGd8bnw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
@@ -36,8 +36,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     devpi-common
     iniconfig
     pkginfo
-    pluggy
     platformdirs
+    pluggy
     requests
   ];
 
@@ -69,7 +69,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "devpi" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.skipBulkUpdate = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "client-[0-9.]+"
+    ];
+  };
 
   meta = {
     description = "Client for devpi, a pypi index server and packaging meta tool";
