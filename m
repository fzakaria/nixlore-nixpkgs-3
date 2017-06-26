From: "remche" <remche@remche.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Yade: init at 2017.01a
Date: Mon, 26 Jun 2017 10:19:39 +0000
Message-ID: <26873.patch.427f14c2564a@nixpkgs.nixlore.dev>
In-Reply-To: <26873@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873/commits/427f14c2564a6af069f6043604c6966f204bcceb
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/yade/default.nix          | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
index dbbde6bb00f6..79b1bc9897a1 100644
--- a/pkgs/applications/science/physics/yade/default.nix
+++ b/pkgs/applications/science/physics/yade/default.nix
@@ -9,22 +9,22 @@ let
     minieigen = pythonPackages.buildPythonPackage rec {
       name = "minieigen";
 
-      src = pkgs.fetchFromGitHub {
+      src = fetchFromGitHub {
         owner = "eudoxos";
         repo = "minieigen";
         rev = "7bd0a2e823333477a2172b428a3801d9cae0800f";
         sha256 = "1jksrbbcxshxx8iqpxkc1y0v091hwji9xvz9w963gjpan4jf61wj";
         };
 
-      buildInputs = [ unzip pythonPackages.boost boost.dev eigen3_3 ];
+      buildInputs = [ unzip pythonPackages.boost boost eigen3_3 ];
 
       patchPhase = ''
         sed -i "s/^.*libraries=libraries.//g" setup.py 
       '';
 
       preConfigure = ''
-        export LDFLAGS="-L${eigen3_3.out}/lib -l boost_python"
-        export CFLAGS="-I${eigen3_3.out}/include/eigen3"
+        export LDFLAGS="-L${eigen3_3}/lib -l boost_python"
+        export CFLAGS="-I${eigen3_3}/include/eigen3"
       '';
 
     };
@@ -50,13 +50,6 @@ in
       cmake
       makeWrapper
       python2Packages.wrapPython
-      gmp.dev
-      mpfr.dev
-      bzip2.dev
-      zlib.dev 
-      glib.dev
-      pcre.dev
-      boost.dev
     ];
 
     buildInputs = [ 
@@ -110,9 +103,7 @@ in
 
     enableParallelBuilding = true;
 
-    preConfigure = ''
-      cmakeFlags="-DCMAKE_INSTALL_PREFIX=$out -DENABLE_GUI=OFF -DSUFFIX=-${version}"
-    '';
+    cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=$out -DENABLE_GUI=OFF -DSUFFIX=-${version}" ];
 
   }
 
