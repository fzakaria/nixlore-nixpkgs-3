From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boltztrap2: moving cmake to nativeBuildInputs
Date: Mon, 19 Aug 2019 15:38:38 +0000
Message-ID: <66939.patch.d57a8b360f7b@nixpkgs.nixlore.dev>
In-Reply-To: <66939@nixpkgs.nixlore.dev>
References: <66939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66939/commits/d57a8b360f7b74c71422c19047c77417db445c28
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaning up test dependencies
---
 pkgs/development/python-modules/boltztrap2/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 823b9ab8c6a4..7981da078003 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -7,7 +7,6 @@
 , matplotlib
 , ase
 , netcdf4
-, pytest
 , pythonOlder
 , cython
 , cmake
@@ -23,17 +22,12 @@ buildPythonPackage rec {
     sha256 = "81e8a5ef8240c6a2205463fa7bc643b8033125237927f5492dab0b5d1aadb35a";
   };
 
-  buildInputs = [ cython cmake ];
-  checkInputs = [ pytest ];
   propagatedBuildInputs = [ spglib numpy scipy matplotlib ase netcdf4 ];
+  nativeBuildInputs = [ cmake cython ];
 
   # pypi release does no include files for tests
   doCheck = false;
 
-  checkPhase = ''
-    py.test
-  '';
-
   meta = with stdenv.lib; {
     homepage = https://www.boltztrap.org/;
     description = "Band-structure interpolator and transport coefficient calculator";
