From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] changed numpy to version 1.9.2, using openblas
Date: Tue, 26 May 2015 00:42:50 +0000
Message-ID: <7996.patch.c5caf62f2951@nixpkgs.nixlore.dev>
In-Reply-To: <7996@nixpkgs.nixlore.dev>
References: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996/commits/c5caf62f2951181906ed32f711442053aaf009eb
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using openblas for numpy and scipy
---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4c7f8894b18..c511d85e9261 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7818,6 +7818,13 @@ let
     preConfigure = ''
       sed -i 's/-faltivec//' numpy/distutils/system_info.py
       sed -i '0,/from numpy.distutils.core/s//import setuptools;from numpy.distutils.core/' setup.py
+      # Create a site.cfg with openblas info
+      cat << EOF > site.cfg
+      [openblas]
+      libraries = openblas
+      library_dirs = ${pkgs.openblas}/lib
+      include_dirs = ${pkgs.openblas}/include
+      EOF
     '';
 
     preBuild = ''
@@ -9160,12 +9167,12 @@ let
     version = "1.5.3";
     # FAIL:test_generate_entry and test_time
     # both tests fail due to time issue that doesn't seem to matter in practice
-    doCheck = false; 
+    doCheck = false;
     src = pkgs.fetchurl {
       url = "https://github.com/pyblosxom/pyblosxom/archive/v${version}.tar.gz";
       sha256 = "0de9a7418f4e6d1c45acecf1e77f61c8f96f036ce034493ac67124626fd0d885";
     };
-  
+
     propagatedBuildInputs = with self; [ pygments markdown ];
 
     meta = {
@@ -11193,10 +11200,17 @@ let
     buildInputs = [ pkgs.gfortran ];
     propagatedBuildInputs = with self; [ numpy ];
 
-    # TODO: add ATLAS=${pkgs.atlas}
+    # Note: BLAS and LAPACK environment variables are set from numpy builder.
+    # Also note that pkgs.openblas is a dependency of numpy.
     preConfigure = ''
-      export BLAS=${pkgs.blas} LAPACK=${pkgs.liblapack}
       sed -i '0,/from numpy.distutils.core/s//import setuptools;from numpy.distutils.core/' setup.py
+      # Create a site.cfg with openblas info
+      cat << EOF > site.cfg
+      [openblas]
+      libraries = openblas
+      library_dirs = ${pkgs.openblas}/lib
+      include_dirs = ${pkgs.openblas}/include
+      EOF
     '';
 
     setupPyBuildFlags = [ "--fcompiler='gnu95'" ];
