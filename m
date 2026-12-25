From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply batched suggestions from code review
Date: Fri, 25 Dec 2026 10:11:01 +0000
Message-ID: <607168.patch.967a6933db8c@nixpkgs.nixlore.dev>
In-Reply-To: <607168@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168/commits/967a6933db8c301eead4e315258f38c748e764be
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simplify python

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/pl/platformio-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index 1787a15e05d5..fb9f531dbc3f 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -32,7 +32,7 @@ buildPythonApplication rec {
 
   patches = [
     (replaceVars ./interpreter.patch {
-      interpreter = (python3.pkgs.python.withPackages (_: dependencies)).interpreter;
+      interpreter = (python3.withPackages (_: dependencies)).interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -219,7 +219,7 @@ buildPythonApplication rec {
   ];
 
   passthru = {
-    python = python3.pkgs.python;
+    python = python3;
   };
 
   meta = {
