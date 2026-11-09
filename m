From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.logfire-api: 4.41.0 -> 6.3.0
Date: Mon, 09 Nov 2026 07:02:55 +0000
Message-ID: <585287.patch.b7b19dfeb61d@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/b7b19dfeb61d887c82cf3888edd3fc310b670185
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/development/python-modules/logfire-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/logfire-api/default.nix b/pkgs/development/python-modules/logfire-api/default.nix
index c559c97bd8b1..67a09a2f7696 100644
--- a/pkgs/development/python-modules/logfire-api/default.nix
+++ b/pkgs/development/python-modules/logfire-api/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  logfire,
+  logfire-sdk,
 
   # build system
   hatchling,
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logfire-api";
-  inherit (logfire) version src;
+  inherit (logfire-sdk) version src;
   pyproject = true;
 
   sourceRoot = "${finalAttrs.src.name}/logfire-api";
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "logfire_api" ];
 
-  meta = logfire.meta // {
+  meta = logfire-sdk.meta // {
     description = "Shim for the Logfire SDK which does nothing unless Logfire is installed";
   };
 })
