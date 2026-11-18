From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/autorandr: build matrixOf's functor from exported bindings
Date: Wed, 18 Nov 2026 01:40:38 +0000
Message-ID: <589721.patch.29f1f5b5f232@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/29f1f5b5f232800342db5e3a5c9a8219ae83cd11
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118014038.l7J06jcGNxXRgTXKThHLpsYtXjIfZDdisIy_YSPYSdg@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/misc/autorandr.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index fb23e2442b12..c1024d8b9e94 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -32,14 +32,16 @@ let
         );
       getSubModules = elemType.getSubModules;
       substSubModules = mod: matrixOf n m (elemType.substSubModules mod);
-      functor = (
-        lib.types.elemTypeFunctor "attrsWith" {
-          inherit
-            elemType
-            name
-            ;
-        }
-      );
+      functor = lib.types.defaultFunctor name // {
+        payload = { inherit elemType; };
+        type = payload: matrixOf n m payload.elemType;
+        binOp =
+          a: b:
+          let
+            merged = a.elemType.typeMerge b.elemType.functor;
+          in
+          if merged == null then null else { elemType = merged; };
+      };
     };
 
   profileModule = lib.types.submodule {
