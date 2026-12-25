From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] platformio: remove old override
Date: Fri, 25 Dec 2026 10:11:00 +0000
Message-ID: <607168.patch.0bede4ec355b@nixpkgs.nixlore.dev>
In-Reply-To: <607168@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168/commits/0bede4ec355bfada971f5d5190beb9ba6ff46a9c
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225101100.-q7IZ4jF7uMO72QGijRg9DbTFNwujr-7AgzwF7qnzT0@z>

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pl/platformio-core/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index fffccba8837e..1787a15e05d5 100644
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
+      interpreter = (python3.pkgs.python.withPackages (_: dependencies)).interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -226,7 +219,7 @@ buildPythonApplication rec {
   ];
 
   passthru = {
-    python = python3Packages.python;
+    python = python3.pkgs.python;
   };
 
   meta = {
