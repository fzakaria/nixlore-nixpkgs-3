From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.types.elemTypeFunctor: take constructor, merge all parameters
Date: Wed, 18 Nov 2026 01:40:38 +0000
Message-ID: <589721.patch.0f87f892af3b@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/0f87f892af3b09404b5646b7e76a17f1048a418e
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 lib/tests/misc.nix | 19 +++++++++++++++++++
 lib/types.nix      | 33 +++++++++++++++++----------------
 2 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..7af3b0993cbd 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5448,4 +5448,23 @@ runTests {
       ))
     ];
   };
+
+  testElemTypeFunctorMergeParameters = {
+    expr =
+      let
+        inherit (types.elemTypeFunctor "test" id { elemType = types.int; }) binOp;
+        payload = n: {
+          inherit n;
+          elemType = types.int;
+        };
+      in
+      [
+        (binOp (payload 3) (payload 3)).n
+        (binOp (payload 3) (payload 2))
+      ];
+    expected = [
+      3
+      null
+    ];
+  };
 }
diff --git a/lib/types.nix b/lib/types.nix
index 9a461063d397..a0d83db4a6ee 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -99,17 +99,20 @@ let
   # Internal functor to help for migrating functor.wrapped to functor.payload.elemType
   # Note that individual attributes can be overridden if needed.
   elemTypeFunctor =
-    name:
+    name: type:
     { elemType, ... }@payload:
     {
-      inherit name payload;
-      type = types.${name};
+      inherit name type payload;
       binOp =
         a: b:
         let
           merged = a.elemType.typeMerge b.elemType.functor;
         in
-        if merged == null then null else { elemType = merged; };
+        # Parameters other than elemType have no merge operation, so they must agree.
+        if merged == null || removeAttrs a [ "elemType" ] != removeAttrs b [ "elemType" ] then
+          null
+        else
+          a // { elemType = merged; };
     };
 
   checkDefsForError =
@@ -179,6 +182,8 @@ rec {
     else
       f.type;
 
+  inherit elemTypeFunctor;
+
   # Default type functor
   defaultFunctor = name: {
     inherit name;
@@ -1068,9 +1073,7 @@ rec {
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "*" ]);
       getSubModules = elemType.getSubModules;
       substSubModules = m: listOf (elemType.substSubModules m);
-      functor = (elemTypeFunctor name { inherit elemType; }) // {
-        type = payload: lib.types.listOf payload.elemType;
-      };
+      functor = elemTypeFunctor name (payload: lib.types.listOf payload.elemType) { inherit elemType; };
       nestedTypes.elemType = elemType;
     };
 
@@ -1456,7 +1459,7 @@ rec {
           inherit lazy placeholder;
         };
       functor =
-        (elemTypeFunctor "attrsWith" {
+        (elemTypeFunctor "attrsWith" lib.types.attrsWith {
           inherit elemType lazy placeholder;
         })
         // {
@@ -1700,8 +1703,8 @@ rec {
       getSubOptions = type.getSubOptions;
       getSubModules = type.getSubModules;
       substSubModules = m: uniq (type.substSubModules m);
-      functor = elemTypeFunctor name { elemType = type; } // {
-        type = payload: lib.types.unique { inherit message; } payload.elemType;
+      functor = elemTypeFunctor name (payload: lib.types.unique { inherit message; } payload.elemType) {
+        elemType = type;
       };
       nestedTypes.elemType = type;
     };
@@ -1766,9 +1769,7 @@ rec {
       getSubOptions = elemType.getSubOptions;
       getSubModules = elemType.getSubModules;
       substSubModules = m: nullOr (elemType.substSubModules m);
-      functor = (elemTypeFunctor name { inherit elemType; }) // {
-        type = payload: lib.types.nullOr payload.elemType;
-      };
+      functor = elemTypeFunctor name (payload: lib.types.nullOr payload.elemType) { inherit elemType; };
       nestedTypes.elemType = elemType;
     };
 
@@ -1796,8 +1797,8 @@ rec {
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<function body>" ]);
       getSubModules = elemType.getSubModules;
       substSubModules = m: functionTo (elemType.substSubModules m);
-      functor = (elemTypeFunctor "functionTo" { inherit elemType; }) // {
-        type = payload: lib.types.functionTo payload.elemType;
+      functor = elemTypeFunctor "functionTo" (payload: lib.types.functionTo payload.elemType) {
+        inherit elemType;
       };
       nestedTypes.elemType = elemType;
     };
@@ -2491,7 +2492,7 @@ rec {
           mt2 = t2.typeMerge (elemAt f'.payload.elemType 1).functor;
         in
         if (name == f'.name) && (mt1 != null) && (mt2 != null) then functor.type mt1 mt2 else null;
-      functor = elemTypeFunctor name {
+      functor = elemTypeFunctor name lib.types.either {
         elemType = [
           t1
           t2
