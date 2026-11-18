From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/autorandr: fix merging of matrixOf types
Date: Wed, 18 Nov 2026 01:40:39 +0000
Message-ID: <589721.patch.5c47a9d31f48@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/5c47a9d31f48444baa677d46ec814d3435e381bf
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118014039.6jSPVlKD8-kiYJP0seig7Tm7U36G3fbQInX5cqGwsOk@z>

Assisted-by: Claude Code (claude-opus-5-5, claude-opus-5-6)
---
 nixos/modules/services/misc/autorandr.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index fb23e2442b12..598760965c54 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -32,14 +32,11 @@ let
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
+      functor =
+        lib.types.elemTypeFunctorWith name (payload: matrixOf payload.n payload.m payload.elemType)
+          {
+            inherit n m elemType;
+          };
     };
 
   profileModule = lib.types.submodule {
