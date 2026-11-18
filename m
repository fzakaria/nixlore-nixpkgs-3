From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.types: keep and compare all parameters when merging in elemTypeFunctor
Date: Wed, 18 Nov 2026 01:40:38 +0000
Message-ID: <589721.patch.03ad2bab9b73@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/03ad2bab9b73bb884e195875cb679afc78846aba
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 lib/tests/misc.nix | 21 +++++++++++++++++++++
 lib/types.nix      |  8 +++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..e3d63ac4f309 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5448,4 +5448,25 @@ runTests {
       ))
     ];
   };
+
+  testElemTypeFunctorMergesElemTypeAndKeepsParameters = {
+    expr =
+      let
+        inherit (types.elemTypeFunctor "test" { elemType = types.int; }) binOp;
+        payload = n: elemType: { inherit n elemType; };
+        merged = binOp (payload 3 types.int) (payload 3 types.int);
+      in
+      {
+        n = merged.n;
+        elemType = merged.elemType.name;
+        differentParameters = binOp (payload 3 types.int) (payload 2 types.int);
+        differentElemTypes = binOp (payload 3 types.int) (payload 3 types.str);
+      };
+    expected = {
+      n = 3;
+      elemType = "int";
+      differentParameters = null;
+      differentElemTypes = null;
+    };
+  };
 }
diff --git a/lib/types.nix b/lib/types.nix
index 9a461063d397..f5c98ac0e432 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -109,7 +109,11 @@ let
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
@@ -179,6 +183,8 @@ rec {
     else
       f.type;
 
+  inherit elemTypeFunctor;
+
   # Default type functor
   defaultFunctor = name: {
     inherit name;
