From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] python: remove psyco
Date: Wed, 09 Dec 2015 09:11:13 +0000
Message-ID: <11572.patch.aa4777c45b17@nixpkgs.nixlore.dev>
In-Reply-To: <11572@nixpkgs.nixlore.dev>
References: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572/commits/aa4777c45b17e98f239c78eef31cf7804abb773b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psyco/default.nix | 14 --------------
 pkgs/top-level/all-packages.nix                   |  2 --
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/development/python-modules/psyco/default.nix

diff --git a/pkgs/development/python-modules/psyco/default.nix b/pkgs/development/python-modules/psyco/default.nix
deleted file mode 100644
index 1bdade67d68c..000000000000
--- a/pkgs/development/python-modules/psyco/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{stdenv, fetchurl, python}:
-
-assert stdenv.system == "i686-linux";
-
-stdenv.mkDerivation {
-  name = "psyco-1.5.2";
-  src = fetchurl {
-    url = mirror://sourceforge/psyco/psyco-1.5.2-src.tar.gz;
-    md5 = "bceb17423d06b573dc7b875d34e79417";
-  };
-  buildInputs = [python];
-  buildPhase = "true";
-  installPhase = "python ./setup.py install --prefix=$out";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 332dd983f0af..9bfc7691f73d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9017,8 +9017,6 @@ let
 
   ecdsa = pythonPackages.ecdsa;
 
-  psyco = callPackage ../development/python-modules/psyco { };
-
   pycairo = pythonPackages.pycairo;
 
   pycapnp = pythonPackages.pycapnp;
