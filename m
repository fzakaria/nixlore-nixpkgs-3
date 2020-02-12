From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Wed, 12 Feb 2020 01:56:01 +0000
Message-ID: <79877.c584978908@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-584978908
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more tinkering I was able to come up with this change:
```diff
diff --git a/lib/customisation.nix b/lib/customisation.nix
index ac234e3b8c6..9944d3330f2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -118,7 +118,10 @@ rec {
     let
       f = if lib.isFunction fn then fn else import fn;
       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
-    in makeOverridable f (auto // args);
+      allPotentialArgs = autoArgs // args;
+      filled = lib.mapAttrs (name: value: allPotentialArgs.${name})
+        (lib.filterAttrs (name: value: ! value) (lib.functionArgs f));
+    in makeOverridable f (filled // auto // args);
 
 
   /* Like callPackage, but for a function that returns an attribute
```
This results in this error now:
```
error: attribute 'fetchFromGithub' missing, at /home/infinisil/src/nixpkgs/lib/customisation.nix:122:43
(use '--show-trace' to show detailed location information)
```
So this change makes it look up all arguments in the available packages, resulting in an attribute access error instead of a function call error for missing arguments. With this, implementing such a feature for attribute access in Nix directly (as in `pkgs.fetchFromGithub` would throw a nice error), would automatically get it for `callPackagesWith` too! Unfortunately the error message doesn't show the location of the function anymore, which is rather unfortunate.

So, this could be implemented in Nix directly, either by:
- Implementing this error for attribute access and using above patch, only downside is the lost error location
- Implementing this error through a builtin `callPackageWith`, with the downside of being very complex and having no real benefit

If losing error location (without `--show-trace`) is acceptable, then using the former is most reasonable. If it is not, then this PR is the next best alternative, at no significant cost (other than not having such errors for all attribute accesses). Perhaps implementing attribute access errors orthogonally would be best.
