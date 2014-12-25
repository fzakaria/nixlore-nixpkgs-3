From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/68] Get rid of debugging output.
Date: Thu, 25 Dec 2014 03:05:39 +0000
Message-ID: <5463.patch.a5e6027ece57@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/a5e6027ece5786f406622179ccceb43c7e83457a
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cabal/ghcjs.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/cabal/ghcjs.nix b/pkgs/build-support/cabal/ghcjs.nix
index df356b6ac991..d74c30180e29 100644
--- a/pkgs/build-support/cabal/ghcjs.nix
+++ b/pkgs/build-support/cabal/ghcjs.nix
@@ -20,7 +20,7 @@ let
   filter                = stdenv.lib.filter;
 in
 
-builtins.trace (ghc.parent.CabalGhcjs.version or null) {
+{
   mkDerivation =
     args : # arguments for the individual package, can modify the defaults
     let # These attributes are removed in the end. This is in order not to spoil the build
@@ -162,7 +162,6 @@ builtins.trace (ghc.parent.CabalGhcjs.version or null) {
 
             # compiles Setup and configures
             configurePhase = ''
-              set -x
               eval "$preConfigure"
 
               ${optionalString self.jailbreak "${ghc.ghc.parent.jailbreakCabal}/bin/jailbreak-cabal ${self.pname}.cabal"}
