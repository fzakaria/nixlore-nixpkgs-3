From: "remche" <remche@remche.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Yade: init at 2017.01a
Date: Mon, 26 Jun 2017 10:19:36 +0000
Message-ID: <26873.patch.cbacc88d7e26@nixpkgs.nixlore.dev>
In-Reply-To: <26873@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873/commits/cbacc88d7e261432031f7f0d045ba9434d7568a1
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/yade/cmake.patch          |  20 +++
 .../science/physics/yade/default.nix          | 122 ++++++++++++++++++
 2 files changed, 142 insertions(+)
 create mode 100644 pkgs/applications/science/physics/yade/cmake.patch
 create mode 100644 pkgs/applications/science/physics/yade/default.nix

diff --git a/pkgs/applications/science/physics/yade/cmake.patch b/pkgs/applications/science/physics/yade/cmake.patch
new file mode 100644
index 000000000000..7efec3c71b5e
--- /dev/null
+++ b/pkgs/applications/science/physics/yade/cmake.patch
@@ -0,0 +1,20 @@
+--- a/cMake/FindCGAL.cmake
++++ b/cMake/FindCGAL.cmake
+@@ -13,11 +13,11 @@
+ IF(CGAL_INCLUDE_DIR AND CGAL_LIBRARIES)
+     SET(CGAL_FOUND TRUE)
+ ELSE(CGAL_INCLUDE_DIR AND CGAL_LIBRARIES)
+-    FIND_PATH(CGAL_INCLUDE_DIR basic.h
+-        /usr/include/CGAL
+-        /usr/local/include/CGAL
+-        $ENV{ProgramFiles}/CGAL/*/include/CGAL
+-        $ENV{SystemDrive}/CGAL/*/include/CGAL
++       FIND_PATH(CGAL_INCLUDE_DIR CGAL/basic.h
++        /usr/include/
++        /usr/local/include/
++        $ENV{ProgramFiles}/CGAL/*/include/
++        $ENV{SystemDrive}/CGAL/*/include/
+     )
+     FIND_LIBRARY(CGAL_LIBRARIES NAMES CGAL libCGAL
+         PATHS
+
diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
new file mode 100644
index 000000000000..b3f5e833766d
--- /dev/null
+++ b/pkgs/applications/science/physics/yade/default.nix
@@ -0,0 +1,122 @@
+{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, cmake, makeWrapper, python27Packages,
+boost, cgal, loki, pythonFull, eigen3_3, bzip2, zlib, openblas, vtk, gmp, gts, metis,
+mpfr, suitesparse, glib, pcre } :
+
+let 
+
+  pythonPackages = python27Packages;
+
+    minieigen = pythonPackages.buildPythonPackage rec {
+      name = "minieigen";
+
+      src = pkgs.fetchFromGitHub {
+        owner = "eudoxos";
+        repo = "minieigen";
+        rev = "7bd0a2e823333477a2172b428a3801d9cae0800f";
+        sha256 = "1jksrbbcxshxx8iqpxkc1y0v091hwji9xvz9w963gjpan4jf61wj";
+        };
+
+      buildInputs = [ unzip pythonPackages.boost boost.dev eigen3_3 ];
+
+      patchPhase = ''
+        sed -i "s/^.*libraries=libraries.//g" setup.py 
+      '';
+
+      preConfigure = ''
+        export LDFLAGS="-L${eigen3_3.out}/lib -l boost_python"
+        export CFLAGS="-I${eigen3_3.out}/include/eigen3"
+      '';
+
+    };
+
+in 
+
+
+  inherit minieigen;
+
+  stdenv.mkDerivation rec {
+
+    name = "yade-${version}";
+    version = "2017.01a";
+
+    meta = {
+      description = "An extensible open-source framework for discrete numerical models, focused on Discrete Element Method";
+      license     = stdenv.lib.licenses.gpl2;
+      homepage    = https://www.yade-dem.org/;
+      platforms   = stdenv.lib.platforms.unix;
+      maintainers = with stdenv.lib.maintainers; [ remche ];
+    };
+
+    nativeBuildInputs = [
+      pkgconfig
+      cmake
+      makeWrapper
+      python2Packages.wrapPython
+      gmp.dev
+      mpfr.dev
+      bzip2.dev
+      zlib.dev 
+      glib.dev
+      pcre.dev
+      boost.dev
+    ];
+
+    buildInputs = [ 
+      boost
+      cgal
+      loki
+      python27Full
+      python27Packages.numpy
+      eigen3_3
+      bzip2
+      zlib
+      openblas
+      vtk
+      gmp
+      gts
+      metis
+      mpfr
+      suitesparse
+      glib
+      pcre
+      minieigen
+    ];
+
+    pythonPath = with pythonPackages; [
+      pygments
+      pexpect
+      decorator
+      numpy
+      ipython
+      ipython_genutils
+      traitlets
+      enum
+      six
+      boost
+      minieigen
+      pillow
+      matplotlib
+    ];
+
+    src = fetchurl
+    {
+      url = "https://launchpad.net/yade/trunk/yade-1.00.0/+download/yade-2017.01a.tar.gz";
+      md5 = "29f83f12f6cdacfd24f1928d90f72906";
+    };
+
+    patches = [ ./cmake.patch ];
+
+    postInstall = ''
+      wrapPythonPrograms
+    '';
+
+    enableParallelBuilding = true;
+
+    preConfigure = ''
+      cmakeFlags="-DCMAKE_INSTALL_PREFIX=$out -DENABLE_GUI=OFF -DSUFFIX=-${version}"
+    '';
+
+  }
+
+
+
