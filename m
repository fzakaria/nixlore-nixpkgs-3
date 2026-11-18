From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/autorandr: fix merging of matrixOf types
Date: Wed, 18 Nov 2026 01:40:39 +0000
Message-ID: <589721.patch.e17824dd6011@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/e17824dd6011da7df52d0a2f6150e08cc4121ebd
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5, claude-opus-5-6)
---
 nixos/modules/services/misc/autorandr.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index fb23e2442b12..4e5847e18fcc 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -32,14 +32,9 @@ let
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
+      functor = lib.types.elemTypeFunctor name { inherit n m elemType; } // {
+        type = payload: matrixOf payload.n payload.m payload.elemType;
+      };
     };
 
   profileModule = lib.types.submodule {
