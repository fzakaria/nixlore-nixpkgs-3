From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.stringsWithDeps: avoid O(n^2) list concat and tail recursion in textClosureList
Date: Thu, 24 Dec 2026 11:51:54 +0000
Message-ID: <606874.patch.639f4ba2e5eb@nixpkgs.nixlore.dev>
In-Reply-To: <606874@nixpkgs.nixlore.dev>
References: <606874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606874/commits/639f4ba2e5eb199fa4c3f9c038e68d543cccbb32
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/strings-with-deps.nix | 84 +++++++++++++++++++++++++--------------
 1 file changed, 54 insertions(+), 30 deletions(-)

diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
index e23003e3e5f9..af6e86b4a15c 100644
--- a/lib/strings-with-deps.nix
+++ b/lib/strings-with-deps.nix
@@ -44,10 +44,12 @@
 let
   inherit (lib)
     concatMapStringsSep
-    head
+    elemAt
+    foldl'
+    genericClosure
+    genList
     isAttrs
-    listToAttrs
-    tail
+    length
     ;
 in
 rec {
@@ -129,40 +131,62 @@ rec {
   textClosureList =
     predefined: arg:
     let
-      f =
-        done: todo:
-        if todo == [ ] then
+      step =
+        acc: entry:
+        if isAttrs entry then
+          let
+            afterDeps = foldl' step acc entry.deps;
+          in
           {
-            result = [ ];
-            inherit done;
+            inherit (afterDeps) done;
+            tail = {
+              v = entry.text;
+              prev = afterDeps.tail;
+            };
           }
+        else if acc.done ? ${entry} then
+          acc
         else
-          let
-            entry = head todo;
-          in
-          if isAttrs entry then
-            let
-              x = f done entry.deps;
-              y = f x.done (tail todo);
-            in
+          step {
+            done = acc.done // {
+              ${entry} = 1;
+            };
+            inherit (acc) tail;
+          } predefined.${entry};
+      final = foldl' step {
+        done = { };
+        tail = null;
+      } arg;
+    in
+    if final.tail == null then
+      [ ]
+    else
+      let
+        # Since the linked list is a single chain 0 -> 1 -> ... -> len-1, every node k+1
+        # is only discovered when expanding k, so both insertion order and key order are
+        # strictly ascending [0, 1, ..., len-1].
+        items = genericClosure {
+          startSet = [
             {
-              result = x.result ++ [ entry.text ] ++ y.result;
-              done = y.done;
+              key = 0;
+              node = final.tail;
             }
-          else if done ? ${entry} then
-            f done (tail todo)
-          else
-            f (
-              done
-              // listToAttrs [
+          ];
+          operator =
+            item:
+            if item.node.prev == null then
+              [ ]
+            else
+              [
                 {
-                  name = entry;
-                  value = 1;
+                  key = item.key + 1;
+                  node = item.node.prev;
                 }
-              ]
-            ) ([ predefined.${entry} ] ++ tail todo);
-    in
-    (f { } arg).result;
+              ];
+        };
+        len = length items;
+      in
+      genList (i: (elemAt items (len - 1 - i)).node.v) len;
 
   textClosureMap =
     f: predefined: names:
