From: "Nicolas Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove types.functionTo.
Date: Fri, 29 Aug 2014 20:49:07 +0000
Message-ID: <3866.patch.4ff1ab5a56f1@nixpkgs.nixlore.dev>
In-Reply-To: <3866@nixpkgs.nixlore.dev>
References: <3866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3866/commits/4ff1ab5a56f1280d2de319ad4eb4b2796e07ed35
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 783e07cdc721..1e7abf36535f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -182,16 +182,6 @@ rec {
       substSubModules = m: nullOr (elemType.substSubModules m);
     };
 
-    functionTo = elemType: mkOptionType {
-      name = "function that evaluates to a(n) ${elemType.name}";
-      check = isFunction;
-      merge = loc: defs:
-        fnArgs: elemType.merge loc (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs);
-      getSubOptions = elemType.getSubOptions;
-      getSubModules = elemType.getSubModules;
-      substSubModules = m: functionTo (elemType.substSubModules m);
-    };
-
     submodule = opts:
       let
         opts' = toList opts;
