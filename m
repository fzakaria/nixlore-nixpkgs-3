From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pykdtree: fix build on darwin (include openmp as buildInput)
Date: Fri, 01 Jun 2018 12:24:09 +0000
Message-ID: <41355.patch.cb2780257c43@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355/commits/cb2780257c4304fd478358ed3527f6935d1d6fac
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykdtree/default.nix | 5 ++---
 pkgs/top-level/python-packages.nix                   | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pykdtree/default.nix b/pkgs/development/python-modules/pykdtree/default.nix
index 6d41e84fb396..86524b6002d6 100644
--- a/pkgs/development/python-modules/pykdtree/default.nix
+++ b/pkgs/development/python-modules/pykdtree/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, numpy, nose }:
+{ stdenv, buildPythonPackage, fetchPypi, numpy, nose, openmp }:
 
 buildPythonPackage rec {
   pname = "pykdtree";
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "79351b79087f473f83fb27a5cd552bd1056f2dfa7acec5d4a68f35a7cbea6776";
   };
 
-  preInstall = ''export USE_OMP=0'';
+  buildInputs = [ openmp ];
 
   propagatedBuildInputs = [ numpy ];
 
@@ -22,4 +22,3 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ psyanticy ];
   };
 }
-
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98e2f552e63f..f9bf8377b38d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -382,7 +382,9 @@ in {
     callPackage = pkgs.callPackage;
   };
 
-  pykdtree = callPackage ../development/python-modules/pykdtree { };
+  pykdtree = callPackage ../development/python-modules/pykdtree {
+    inherit (pkgs.llvmPackages) openmp;
+  };
 
   pyparser = callPackage ../development/python-modules/pyparser { };
 
