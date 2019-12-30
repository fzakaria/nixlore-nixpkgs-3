From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] pythonPackages.tifffile: add missing dependency
Date: Mon, 30 Dec 2019 15:45:59 +0000
Message-ID: <76705.patch.3294887b2b8b@nixpkgs.nixlore.dev>
In-Reply-To: <76705@nixpkgs.nixlore.dev>
References: <76705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76705/commits/3294887b2b8b0b80523a8f5ff46c9f73e43b046d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba31a6835df40677095ffa952d3a2e07c95555a0)
---
 pkgs/development/python-modules/tifffile/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
index 8aafc39fc344..02ca26960d04 100644
--- a/pkgs/development/python-modules/tifffile/default.nix
+++ b/pkgs/development/python-modules/tifffile/default.nix
@@ -1,6 +1,7 @@
-{ lib, fetchPypi, buildPythonPackage, isPy27
+{ lib, fetchPypi, buildPythonPackage, isPy27, isPy3k
 , numpy, enum34, futures, pathlib
 , pytest
+, imagecodecs-lite
 }:
 
 buildPythonPackage rec {
@@ -24,10 +25,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy ]
     ++ lib.optionals isPy27 [ futures enum34 pathlib ];
+    ++ lib.optionals isPy3k [ imagecodecs-lite ];
 
   meta = with lib; {
     description = "Read and write image data from and to TIFF files.";
-    homepage = https://www.lfd.uci.edu/~gohlke/;
+    homepage = "https://www.lfd.uci.edu/~gohlke/";
     maintainers = [ maintainers.lebastr ];
     license = licenses.bsd3;
   };
