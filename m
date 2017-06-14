From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.netcdf4: add missing cython dependency
Date: Wed, 14 Jun 2017 12:35:15 +0000
Message-ID: <26570.patch.b25dd83c63f0@nixpkgs.nixlore.dev>
In-Reply-To: <26570@nixpkgs.nixlore.dev>
References: <26570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26570/commits/b25dd83c63f09ab6d4f975c5f4c61ce6fc2ffc78
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netcdf4.nix   | 37 -----------------
 .../python-modules/netcdf4/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 42 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/netcdf4.nix
 create mode 100644 pkgs/development/python-modules/netcdf4/default.nix

diff --git a/pkgs/development/python-modules/netcdf4.nix b/pkgs/development/python-modules/netcdf4.nix
deleted file mode 100644
index b123921a1cea..000000000000
--- a/pkgs/development/python-modules/netcdf4.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, buildPythonPackage, fetchurl, isPyPy
-, numpy, zlib, netcdf, hdf5, curl, libjpeg
-}:
-buildPythonPackage rec {
-  pname = "netCDF4";
-  name = "${pname}-${version}";
-  version = "1.2.8";
-
-  disabled = isPyPy;
-
-  src = fetchurl {
-    url = "mirror://pypi/n/netCDF4/${name}.tar.gz";
-    sha256 = "31eb4eae5fd3b2bd8f828721142ddcefdbf10287281bf6f636764dd7957f8450";
-  };
-
-  propagatedBuildInputs = [
-    numpy
-    zlib
-    netcdf
-    hdf5
-    curl
-    libjpeg
-  ];
-
-  # Variables used to configure the build process
-  USE_NCCONFIG="0";
-  HDF5_DIR="${hdf5}";
-  NETCDF4_DIR="${netcdf}";
-  CURL_DIR="${curl.dev}";
-  JPEG_DIR="${libjpeg.dev}";
-
-  meta = with stdenv.lib; {
-    description = "Interface to netCDF library (versions 3 and 4)";
-    homepage = https://pypi.python.org/pypi/netCDF4;
-    license = licenses.free;  # Mix of license (all MIT* like)
-  };
-}
diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
new file mode 100644
index 000000000000..8f06957bf22d
--- /dev/null
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, buildPythonPackage, fetchurl, isPyPy
+, numpy, zlib, netcdf, hdf5, curl, libjpeg, cython
+}:
+buildPythonPackage rec {
+  pname = "netCDF4";
+  name = "${pname}-${version}";
+  version = "1.2.8";
+
+  disabled = isPyPy;
+
+  src = fetchurl {
+    url = "mirror://pypi/n/netCDF4/${name}.tar.gz";
+    sha256 = "31eb4eae5fd3b2bd8f828721142ddcefdbf10287281bf6f636764dd7957f8450";
+  };
+
+  buildInputs = [
+    cython
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    zlib
+    netcdf
+    hdf5
+    curl
+    libjpeg
+  ];
+
+  # Variables used to configure the build process
+  USE_NCCONFIG="0";
+  HDF5_DIR="${hdf5}";
+  NETCDF4_DIR="${netcdf}";
+  CURL_DIR="${curl.dev}";
+  JPEG_DIR="${libjpeg.dev}";
+
+  meta = with stdenv.lib; {
+    description = "Interface to netCDF library (versions 3 and 4)";
+    homepage = https://pypi.python.org/pypi/netCDF4;
+    license = licenses.free;  # Mix of license (all MIT* like)
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55128c4aaa49..9e957218263e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8066,7 +8066,7 @@ in {
     };
   };
 
-  netcdf4 = callPackage ../development/python-modules/netcdf4.nix { };
+  netcdf4 = callPackage ../development/python-modules/netcdf4 { };
 
   Nikola = callPackage ../development/python-modules/Nikola { };
 
