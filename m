From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.types: add elemTypeFunctorWith, merge all parameters
Date: Wed, 18 Nov 2026 01:40:38 +0000
Message-ID: <589721.patch.9deb06f1c92f@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/9deb06f1c92f7b4d83422b5b20f659af42a05e08
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118014038.NLwi-tYVvPwhrLV2OvxZdp4VFOeB25WVSSnXSORRI_M@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 lib/tests/misc.nix | 19 +++++++++++++++++++
 lib/types.nix      | 18 +++++++++++++-----
 2 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..689e03ef294d 100644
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
+        inherit (types.elemTypeFunctorWith "test" id { elemType = types.int; }) binOp;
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
index 9a461063d397..49ed51937d93 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -98,18 +98,24 @@ let
 
   # Internal functor to help for migrating functor.wrapped to functor.payload.elemType
   # Note that individual attributes can be overridden if needed.
-  elemTypeFunctor =
-    name:
+  elemTypeFunctor = name: elemTypeFunctorWith name types.${name};
+
+  # Like elemTypeFunctor, for types that are not in lib.types.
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
@@ -179,6 +185,8 @@ rec {
     else
       f.type;
 
+  inherit elemTypeFunctorWith;
+
   # Default type functor
   defaultFunctor = name: {
     inherit name;
