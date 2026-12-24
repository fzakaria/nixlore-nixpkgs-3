From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.stringsWithDeps: avoid O(n^2) list concat and tail recursion in textClosureList
Date: Thu, 24 Dec 2026 11:51:54 +0000
Message-ID: <606874.patch.f8ead43406a0@nixpkgs.nixlore.dev>
In-Reply-To: <606874@nixpkgs.nixlore.dev>
References: <606874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606874/commits/f8ead43406a0ad8e58ca45b5781855c059f5df68
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/strings-with-deps.nix | 63 ++++++++++++++++++++-------------------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
index e23003e3e5f9..153e305685a3 100644
--- a/lib/strings-with-deps.nix
+++ b/lib/strings-with-deps.nix
@@ -43,11 +43,10 @@
 
 let
   inherit (lib)
+    concatLists
     concatMapStringsSep
-    head
+    foldl'
     isAttrs
-    listToAttrs
-    tail
     ;
 in
 rec {
@@ -129,40 +128,42 @@ rec {
   textClosureList =
     predefined: arg:
     let
-      f =
-        done: todo:
-        if todo == [ ] then
-          {
-            result = [ ];
-            inherit done;
-          }
-        else
+      step =
+        acc: entry:
+        if isAttrs entry then
           let
-            entry = head todo;
+            afterDeps = if entry.deps == [ ] then acc else foldl' step acc entry.deps;
           in
-          if isAttrs entry then
-            let
-              x = f done entry.deps;
-              y = f x.done (tail todo);
-            in
+          if afterDeps.n == 32 then
             {
-              result = x.result ++ [ entry.text ] ++ y.result;
-              done = y.done;
+              inherit (afterDeps) done;
+              chunks = afterDeps.chunks ++ [ afterDeps.buf ];
+              buf = [ entry.text ];
+              n = 1;
             }
-          else if done ? ${entry} then
-            f done (tail todo)
           else
-            f (
-              done
-              // listToAttrs [
-                {
-                  name = entry;
-                  value = 1;
-                }
-              ]
-            ) ([ predefined.${entry} ] ++ tail todo);
+            {
+              inherit (afterDeps) done chunks;
+              buf = afterDeps.buf ++ [ entry.text ];
+              n = afterDeps.n + 1;
+            }
+        else if acc.done ? ${entry} then
+          acc
+        else
+          step {
+            done = acc.done // {
+              ${entry} = 1;
+            };
+            inherit (acc) chunks buf n;
+          } predefined.${entry};
+      final = foldl' step {
+        done = { };
+        chunks = [ ];
+        buf = [ ];
+        n = 0;
+      } arg;
     in
-    (f { } arg).result;
+    if final.chunks == [ ] then final.buf else concatLists (final.chunks ++ [ final.buf ]);
 
   textClosureMap =
     f: predefined: names:
