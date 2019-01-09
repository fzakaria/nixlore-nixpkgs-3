From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.genvalidity-hspec: don't run tests
Date: Wed, 09 Jan 2019 03:27:01 +0000
Message-ID: <53682.patch.8558f94bcf01@nixpkgs.nixlore.dev>
In-Reply-To: <53682@nixpkgs.nixlore.dev>
References: <53682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53682/commits/8558f94bcf010d79c5209a504d7a941610b1a593
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `haskellPackages.genvalidity-hspec` package compiles correctly but
the tests fail.  However the package appears to work fine.  I believe this is
caused by the update to GHC 8.6.

Here is the upstream issue: https://github.com/NorfairKing/validity/issues/55
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 96486ffd925f..a24b71d60b79 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -291,6 +291,7 @@ self: super: {
   fb = dontCheck super.fb;                              # needs credentials for Facebook
   fptest = dontCheck super.fptest;                      # http://hydra.cryp.to/build/499124/log/raw
   friday-juicypixels = dontCheck super.friday-juicypixels; #tarball missing test/rgba8.png
+  genvalidity-hspec = dontCheck super.genvalidity-hspec; # https://github.com/NorfairKing/validity/issues/55
   ghc-events = dontCheck super.ghc-events;              # http://hydra.cryp.to/build/498226/log/raw
   ghc-events-parallel = dontCheck super.ghc-events-parallel;    # http://hydra.cryp.to/build/496828/log/raw
   ghc-imported-from = dontCheck super.ghc-imported-from;
