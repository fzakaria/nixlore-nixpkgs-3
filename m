From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghcHEAD: update to latest upstream (20160930).
Date: Tue, 04 Oct 2016 16:48:43 +0000
Message-ID: <19228.patch.4b34e4a7cbc8@nixpkgs.nixlore.dev>
In-Reply-To: <19228@nixpkgs.nixlore.dev>
References: <19228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19228/commits/4b34e4a7cbc86eef0b0c2a62fe50941429094f5c
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes several fixes necessary for inline-java full functionality.
---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index eebdaca5f83c..aad8a9f6bcba 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -6,14 +6,14 @@ let
   inherit (bootPkgs) ghc;
 
 in stdenv.mkDerivation rec {
-  version = "8.1.20160826";
+  version = "8.1.20160930";
   name = "ghc-${version}";
-  rev = "0050aff22ba04baca732bf5124002417ab667f8a";
+  rev = "9e862765ffe161da8a4fd9cd67b0a600874feaa9";
 
   src = fetchgit {
     url = "git://git.haskell.org/ghc.git";
     inherit rev;
-    sha256 = "1iirb11fr8914pb6i988cfji56gs698ll819bgb0hpcdkrmffwqc";
+    sha256 = "01fmp5yrh3is8vzv2vabkzlvm1ry1zcq99m078plx9wgy20giq59";
   };
 
   patches = [
