From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/autorandr: reject merging matrixOf types of different dimensions
Date: Wed, 18 Nov 2026 01:40:39 +0000
Message-ID: <589721.patch.4cb6e3fcd3ab@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/4cb6e3fcd3ab3f9489e269a2a5abd5b786ed5cd9
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118014039.TUwhzkCR64kE7hdzA2g8luXqhy5PAltti5xirCE6KjE@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 nixos/modules/services/misc/autorandr.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index c1024d8b9e94..8c5bfb82a44e 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -33,14 +33,20 @@ let
       getSubModules = elemType.getSubModules;
       substSubModules = mod: matrixOf n m (elemType.substSubModules mod);
       functor = lib.types.defaultFunctor name // {
-        payload = { inherit elemType; };
-        type = payload: matrixOf n m payload.elemType;
+        payload = { inherit n m elemType; };
+        type = payload: matrixOf payload.n payload.m payload.elemType;
         binOp =
           a: b:
           let
             merged = a.elemType.typeMerge b.elemType.functor;
           in
-          if merged == null then null else { elemType = merged; };
+          if a.n != b.n || a.m != b.m || merged == null then
+            null
+          else
+            {
+              inherit (a) n m;
+              elemType = merged;
+            };
       };
     };
 
