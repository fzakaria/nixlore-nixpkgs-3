From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/autorandr: use elemTypeFunctor for matrixOf
Date: Wed, 18 Nov 2026 01:40:41 +0000
Message-ID: <589721.patch.3d92f96e4f58@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/3d92f96e4f5864395ed166b7f4da444a0da07cc8
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 nixos/modules/services/misc/autorandr.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index 8c5bfb82a44e..4e5847e18fcc 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -32,21 +32,8 @@ let
         );
       getSubModules = elemType.getSubModules;
       substSubModules = mod: matrixOf n m (elemType.substSubModules mod);
-      functor = lib.types.defaultFunctor name // {
-        payload = { inherit n m elemType; };
+      functor = lib.types.elemTypeFunctor name { inherit n m elemType; } // {
         type = payload: matrixOf payload.n payload.m payload.elemType;
-        binOp =
-          a: b:
-          let
-            merged = a.elemType.typeMerge b.elemType.functor;
-          in
-          if a.n != b.n || a.m != b.m || merged == null then
-            null
-          else
-            {
-              inherit (a) n m;
-              elemType = merged;
-            };
       };
     };
 
