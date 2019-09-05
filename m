From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: fix build and disable profiling by default
Date: Thu, 05 Sep 2019 03:05:21 +0000
Message-ID: <68009.c528176685@nixpkgs.nixlore.dev>
In-Reply-To: <68009@nixpkgs.nixlore.dev>
References: <68009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68009#issuecomment-528176685
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we want to reduce the number of generated Haskell packages, but this also works with the older version of `happy` we already have.  The following change still compiles:

```diff
diff --git a/pkgs/development/compilers/ghcjs-ng/default.nix b/pkgs/development/compilers/ghcjs-ng/default.nix
index 6c39263ca3d..5608fefc54b 100644
--- a/pkgs/development/compilers/ghcjs-ng/default.nix
+++ b/pkgs/development/compilers/ghcjs-ng/default.nix
@@ -24,7 +24,7 @@ let
     configuredSrc = callPackage ./configured-ghcjs-src.nix {
       inherit ghcjsSrc;
       inherit (bootPkgs) ghc alex;
-      happy = bootPkgs.happy_1_19_9;
+      happy = bootPkgs.happy_1_19_5;
     };
     genStage0 = callPackage ./mk-stage0.nix { inherit (passthru) configuredSrc; };
     bootPkgs = bootPkgs.extend (lib.foldr lib.composeExtensions (_:_:{}) [
@@ -36,7 +36,7 @@ let
       (callPackage ./common-overrides.nix {
         inherit haskellLib;
         inherit (bootPkgs) alex;
-        happy = bootPkgs.happy_1_19_9;
+        happy = bootPkgs.happy_1_19_5;
       })
       ghcjsDepOverrides
     ]);
```
