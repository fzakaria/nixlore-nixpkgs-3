From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.debug: hoist testsToRun lookup set in runTests
Date: Thu, 24 Dec 2026 11:52:03 +0000
Message-ID: <606877.patch.bf66d370b447@nixpkgs.nixlore.dev>
In-Reply-To: <606877@nixpkgs.nixlore.dev>
References: <606877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606877/commits/bf66d370b44717359640946a60ed60325869e835
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/debug.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 0132da9d779e..a2afa91304a1 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -27,6 +27,7 @@ let
     foldl'
     generators
     id
+    listToAttrs
     mapAttrs
     ;
 in
@@ -511,18 +512,23 @@ rec {
   */
   runTests =
     tests:
+    let
+      testsToRun = if tests ? tests then tests.tests else [ ];
+      hasFilter = testsToRun != [ ];
+      testsToRunSet = listToAttrs (
+        map (name: {
+          inherit name;
+          value = true;
+        }) testsToRun
+      );
+    in
     concatLists (
       attrValues (
         mapAttrs (
           name: test:
-          let
-            testsToRun = if tests ? tests then tests.tests else [ ];
-          in
           if
-            (substring 0 4 name == "test" || elem name testsToRun)
-            && ((testsToRun == [ ]) || elem name tests.tests)
+            (if hasFilter then testsToRunSet ? ${name} else substring 0 4 name == "test")
             && (test.expr != test.expected)
-
           then
             [
               {
