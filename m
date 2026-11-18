From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/autorandr: fix merging of matrixOf types
Date: Wed, 18 Nov 2026 01:40:39 +0000
Message-ID: <589721.patch.f5664e275a6d@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/f5664e275a6dbf841608b3bdec027e22a59ee128
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5, claude-opus-5-6)
---
 nixos/modules/services/misc/autorandr.nix | 24 ++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index fb23e2442b12..fc1d2d877a34 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -32,14 +32,24 @@ let
         );
       getSubModules = elemType.getSubModules;
       substSubModules = mod: matrixOf n m (elemType.substSubModules mod);
-      functor = (
-        lib.types.elemTypeFunctor "attrsWith" {
-          inherit
-            elemType
-            name
-            ;
+      functor =
+        lib.types.elemTypeFunctorWith name (payload: matrixOf payload.n payload.m payload.elemType) {
+          inherit n m elemType;
         }
-      );
+        // {
+          binOp =
+            a: b:
+            let
+              merged = a.elemType.typeMerge b.elemType.functor;
+            in
+            if a.n != b.n || a.m != b.m || merged == null then
+              null
+            else
+              {
+                inherit (a) n m;
+                elemType = merged;
+              };
+        };
     };
 
   profileModule = lib.types.submodule {
