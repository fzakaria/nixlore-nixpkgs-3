From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] ghcjs: remove commented-out buildLocalCabalWithArgs
Date: Thu, 25 Dec 2014 03:06:31 +0000
Message-ID: <5463.patch.e92c65f37d8b@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/e92c65f37d8b76599fd5b0ba1ccf2ab6a699a14b
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 8c6312b18c01..255c87768eaf 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -336,27 +336,6 @@
         unorderedContainers = self.unorderedContainers_0_2_5_0;
         vector_0_10_11_0 = null;
         vector = self.vector_0_10_11_0;
-/*
-        buildLocalCabalWithArgs = { src, name, args ? {}, cabalDrvArgs ? { jailbreak = true; }, cabal2nix ? packages_ghc784.cabal2nix }: let
-          cabalExpr = pkgs.stdenv.mkDerivation ({
-            name = "${name}.nix";
-
-            buildCommand = ''
-            ${cabal2nix}/bin/cabal2nix ${src + "/${name}.cabal"} --sha256=FILTERME \
-                | grep -v FILTERME | sed \
-                  -e 's/licenses.proprietary/licenses.unfree/' \
-                  -e 's/{ cabal/{ cabal, cabalInstall, cabalDrvArgs ? {}, src/' \
-                  -e 's/cabal.mkDerivation (self: {/cabal.mkDerivation (self: cabalDrvArgs \/\/ {/' \
-                  -e 's/buildDepends = \[/buildDepends = \[ cabalInstall/' \
-                  -e 's/pname = \([^\n]*\)/pname = \1\n  inherit src;\n/'  > $out
-            '';
-
-          } // pkgs.lib.optionalAttrs pkgs.stdenv.isLinux {
-            LANG = "en_US.UTF-8";
-            LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
-          });
-        in self.callPackage cabalExpr ({ inherit src cabalDrvArgs; } // args);
-*/
       };
       extension = self: super: {
         ghcjsDom = with self; super.ghcjsDom.override {
