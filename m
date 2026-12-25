From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] platformio: remove old override
Date: Fri, 25 Dec 2026 10:11:00 +0000
Message-ID: <607168.patch.30135b822c0d@nixpkgs.nixlore.dev>
In-Reply-To: <607168@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168/commits/30135b822c0dd195f2794a2badc6af3e793e8435
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/pl/platformio-core/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index fffccba8837e..fb9f531dbc3f 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -11,14 +11,7 @@
   udevCheckHook,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: { };
-  };
-  python3Packages = python.pkgs;
-in
-with python3Packages;
+with python3.pkgs;
 buildPythonApplication rec {
   pname = "platformio";
   version = "6.2.0";
@@ -39,7 +32,7 @@ buildPythonApplication rec {
 
   patches = [
     (replaceVars ./interpreter.patch {
-      interpreter = (python3Packages.python.withPackages (_: dependencies)).interpreter;
+      interpreter = (python3.withPackages (_: dependencies)).interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -226,7 +219,7 @@ buildPythonApplication rec {
   ];
 
   passthru = {
-    python = python3Packages.python;
+    python = python3;
   };
 
   meta = {
