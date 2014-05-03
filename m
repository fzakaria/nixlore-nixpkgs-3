From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: update HEAD version
Date: Sat, 03 May 2014 09:22:44 +0000
Message-ID: <2480.patch.03a4f0c6fb68@nixpkgs.nixlore.dev>
In-Reply-To: <2480@nixpkgs.nixlore.dev>
References: <2480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2480/commits/03a4f0c6fb686252125c4e16dab1f34cf1b58bff
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #2428.
---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 pkgs/top-level/haskell-defaults.nix     | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index cc220eb7b1c2..de9f2e164ee5 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, ghc, perl, gmp, ncurses, happy, alex }:
 
 stdenv.mkDerivation rec {
-  version = "7.9.20140313";
+  version = "7.9.20140430";
   name = "ghc-${version}";
 
   src = fetchurl {
-    url = "http://cryp.to/${name}.tar.xz";
-    sha256 = "03i9ajgzlp2y0qq7qnmyji6vdcgx2xnsyrc2zbqbziinf86igwhi";
+    url = http://deb.haskell.org/dailies/2014-05-01/ghc_7.9.20140430.orig.tar.bz2;
+    sha256 = "072c1d71idi7jw711icn1wz4q64laasvb0ii8xvg5mbhi9szbwk4";
   };
 
   buildInputs = [ ghc perl gmp ncurses happy alex ];
diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 5a84b4339e22..1828b954ce62 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -413,7 +413,8 @@
   # Reasonably current HEAD snapshot. Should *always* be lowPrio.
   packages_ghcHEAD =
     packages { ghcPath = ../development/compilers/ghc/head.nix;
-               ghcBinary = ghc742Binary;
+               # Use the 7.8.2 package to bootstrap.
+               ghcBinary = pkgs.haskellPackages_ghc782.ghc;
                prefFun = ghcHEADPrefs;
                extraArgs = {
                  happy = pkgs.haskellPackages.happy_1_19_2;
