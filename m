From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.types: add elemTypeFunctorWith
Date: Wed, 18 Nov 2026 01:40:38 +0000
Message-ID: <589721.patch.43c3680bb0b6@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/43c3680bb0b6712b1c5b9201fb233fd94c93dcfa
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6, Claude Sonnet 5.5)
---
 lib/tests/misc.nix | 57 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/types.nix      | 13 +++++++----
 2 files changed, 66 insertions(+), 4 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..fb274b32843b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5448,4 +5448,61 @@ runTests {
       ))
     ];
   };
+
+  testElemTypeFunctorWithDefaultBinOp = {
+    expr =
+      let
+        payload = {
+          f = x: x;
+          elemType = types.int;
+        };
+      in
+      attrNames ((types.elemTypeFunctorWith "test" id payload).binOp payload payload);
+    expected = [ "elemType" ];
+  };
+
+  testElemTypeFunctorWithCustomBinOp = {
+    expr =
+      let
+        sizedListOf =
+          n: elemType:
+          lib.mkOptionType {
+            name = "sizedListOf";
+            functor =
+              types.elemTypeFunctorWith "sizedListOf" (payload: sizedListOf payload.n payload.elemType) {
+                inherit n elemType;
+              }
+              // {
+                binOp =
+                  a: b:
+                  let
+                    merged = a.elemType.typeMerge b.elemType.functor;
+                  in
+                  if a.n != b.n || merged == null then
+                    null
+                  else
+                    {
+                      inherit (a) n;
+                      elemType = merged;
+                    };
+              };
+          };
+        merge = a: b: a.typeMerge b.functor;
+        merged = merge (sizedListOf 3 types.int) (sizedListOf 3 types.int);
+      in
+      {
+        inherit (merged) name;
+        inherit (merged.functor.payload) n;
+        elemType = merged.functor.payload.elemType.name;
+        differentSize = merge (sizedListOf 3 types.int) (sizedListOf 2 types.int);
+        differentElemType = merge (sizedListOf 3 types.int) (sizedListOf 3 types.str);
+      };
+    expected = {
+      name = "sizedListOf";
+      n = 3;
+      elemType = "int";
+      differentSize = null;
+      differentElemType = null;
+    };
+  };
 }
diff --git a/lib/types.nix b/lib/types.nix
index 9a461063d397..c636ced0a55b 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -98,12 +98,15 @@ let
 
   # Internal functor to help for migrating functor.wrapped to functor.payload.elemType
   # Note that individual attributes can be overridden if needed.
-  elemTypeFunctor =
-    name:
+  elemTypeFunctor = name: elemTypeFunctorWith name types.${name};
+
+  # Like elemTypeFunctor, for types that are not in lib.types.
+  # The default binOp only keeps elemType; override it if the payload has other parameters.
+  elemTypeFunctorWith =
+    name: type:
     { elemType, ... }@payload:
     {
-      inherit name payload;
-      type = types.${name};
+      inherit name type payload;
       binOp =
         a: b:
         let
@@ -179,6 +182,8 @@ rec {
     else
       f.type;
 
+  inherit elemTypeFunctorWith;
+
   # Default type functor
   defaultFunctor = name: {
     inherit name;
