From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Sun, 22 Mar 2020 01:30:22 +0000
Message-ID: <83098.c602132784@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-602132784
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is happening because `cabal2nix` itself transitively depends on `time-compat`, so overriding `time-compat` to _use_ `cabal2nix` causes cyclic dependencies.

An easy fix is just to get `cabal2nix` from a separate package set:

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68f16bae741..822df0de4a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1351,7 +1351,7 @@ in
 
   cue2pops = callPackage ../tools/cd-dvd/cue2pops { };
 
-  cabal2nix-unwrapped = haskell.lib.justStaticExecutables (haskell.lib.generateOptparseApplicativeCompletion "cabal2nix" haskellPackages.cabal2nix);
+  cabal2nix-unwrapped = haskell.lib.justStaticExecutables (haskell.lib.generateOptparseApplicativeCompletion "cabal2nix" haskell.packages.ghc882.cabal2nix);
 
   cabal2nix = symlinkJoin {
     inherit (cabal2nix-unwrapped) name meta;
```

------------------------------------

@madjar In https://github.com/NixOS/nixpkgs/pull/81125#issuecomment-591480366 we were discussing why `cabal2nix` was being pulled from a separate package set.  I guess this is the reason?  If `cabal2nix` is pulled from a different package set, then it won't cause these circular dependencies.

Could you send a PR fixing this?  (Probably just applying my patch from above...)
