From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] haskell.packages.ghc914.hlint: remove broken marker
Date: Sat, 21 Nov 2026 12:31:27 +0000
Message-ID: <591265.patch.78cc38ae48a2@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/78cc38ae48a22d8f2978c3c4d167e3236aa7527b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does still not build, but marking it broken hides it from our new
maintained-next jobset, which hurts visibility of how far we've come for
the next GHC bump.

It also shows up as an eval error on hydra due to a reverse dependency.
---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 3ef9e6da0117..92bc28ee3277 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -108,10 +108,6 @@ with haskellLib;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_14_1_20251220;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
 
-  # hlint does not support GHC 9.14 yet, it requires ghc-lib-parser 9.12
-  # https://github.com/ndmitchell/hlint/issues/1672
-  hlint = markBroken super.hlint;
-
   # hoogle only needs the hackage-revdeps library, which works with the
   # Cabal bundled with GHC. Its executables depend on cabal-install 3.18,
   # which uses a newer process than optparse-applicative, so drop them.
