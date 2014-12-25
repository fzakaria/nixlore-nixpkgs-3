From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/68] ghcjs: remove commented-out ghcjs-prim
Date: Thu, 25 Dec 2014 03:06:21 +0000
Message-ID: <5463.patch.dcee26642cd4@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/dcee26642cd49857c789b7f70055d100c5253304
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ghcjs/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/tools/haskell/ghcjs/default.nix b/pkgs/development/tools/haskell/ghcjs/default.nix
index b6034916a6e2..47bb656bc305 100644
--- a/pkgs/development/tools/haskell/ghcjs/default.nix
+++ b/pkgs/development/tools/haskell/ghcjs/default.nix
@@ -25,16 +25,6 @@ let
     rev = "5e11d33cb74f8522efca0ace8365c0dc994b10f6";
     sha256 = "13i78wd064v0nvvx6js5wqw6s01hhf1s7z03c4465xp64a817gk4";
   };
-  #ghcjsPrim = cabal.mkDerivation (self: {
-  #  pname = "ghcjs-prim";
-  #  version = "0.1.0.0";
-  #  src = fetchgit {
-  #    url = git://github.com/ghcjs/ghcjs-prim.git;
-  #    rev = "8e003e1a1df10233bc3f03d7bbd7d37de13d2a84";
-  #    sha256 = "11k2r87s58wmpxykn61lihn4vm3x67cm1dygvdl26papifinj6pz";
-  #  };
-  #  buildDepends = [ primitive ];
-  #});
 in cabal.mkDerivation (self: rec {
   pname = "ghcjs";
   inherit version;
