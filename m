From: =?utf-8?q?Markus_M=C3=BCller?= <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] netcdf4:init at 1.5.1.2
Date: Fri, 23 Aug 2019 12:23:24 +0000
Message-ID: <67338.patch.ba31bab9e295@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/ba31bab9e295062c37be78f7ea68ef093b29d947
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generalized  the expression to be able to create a version with parallel
IO. If the function is called with netcdf-mpi, hdf5-mpi and mpi4py
it now produces a version that can access netcdf4 files in parallel.
I tested this with a small python script that uses parallel IO.
This should probably go to the original testsuite of the package which
is disabled in the nix expression I started with.
So I did not touch this part.
The patch is necessary since the original setup.py does not find
the parallel version of the netcdf although it is there since it
inspects the header file with a pattern that is propably only present in
the newest version. I made a pullrequest to the upstream maintainers to
generelize the pattern so that the patch will no longer be needed.
---
 .../python-modules/netcdf4/default.nix        | 78 ++++++++++++++++++-
 .../python-modules/netcdf4/skipDapTest.patch  | 60 ++++++++++++++
 2 files changed, 137 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/netcdf4/skipDapTest.patch

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 62373ebc42d6..99cec940140d 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -1,12 +1,53 @@
+<<<<<<< HEAD
 { stdenv, lib, buildPythonPackage, fetchPypi, isPyPy, pytest
 , numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime
 }:
 buildPythonPackage rec {
   pname = "netCDF4";
   version = "1.5.3";
+=======
+{ stdenv, buildPythonPackage, fetchPypi, isPyPy, pytest
+, numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime 
+,mpi4py ? null, openssh ? null}:
+assert (mpi4py!= null) -> 
+  openssh != null
+  && hdf5.mpi == mpi4py.mpi 
+  && netcdf.mpi == mpi4py.mpi;
+>>>>>>> netcdf4:init at 1.5.1.2
 
-  disabled = isPyPy;
+let 
+  mpiSupport = (mpi4py!=null);
+  mpi= if mpiSupport then mpi4py.mpi else null;
+in
+  buildPythonPackage rec {
+    pname = "netCDF4";
+    version = "1.5.1.2";
+  
+    disabled = isPyPy;
+    
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "161pqb7xc9nj0dlnp6ply8c6zv68y1frq619xqfrpmc9s1932jzk";
+    };
+  
+    checkInputs = [ pytest ];
+  
+    buildInputs = [
+      cython 
+      mpi 
+    ];
+  
+    propagatedBuildInputs = [
+      cftime
+      numpy
+      zlib
+      netcdf
+      hdf5
+      curl
+      libjpeg
+    ] ++ (if mpiSupport then [mpi4py openssh] else []);
 
+<<<<<<< HEAD
   src = fetchPypi {
     inherit pname version;
     sha256 = "2a3ca855848f4bbf07fac366da77a681fcead18c0a8813d91d46302f562dc3be";
@@ -48,3 +89,38 @@ buildPythonPackage rec {
     license = licenses.free;  # Mix of license (all MIT* like)
   };
 }
+=======
+    patches=[./parallel4Detection.patch];
+  
+    preBuild= if mpiSupport then ''
+      makeFlagsArray+=( CC=mpicc CXX=mpicxx )
+    '' else "";
+
+    checkPhase = ''
+      py.test test/tst_*.py
+    '';
+  
+    # Tests need fixing.
+    doCheck = false;
+  
+    # Variables used to configure the build process
+    USE_NCCONFIG="0";
+    HDF5_DIR="${hdf5}";
+    NETCDF4_DIR="${netcdf}";
+    CURL_DIR="${curl.dev}";
+    JPEG_DIR="${libjpeg.dev}";
+    #  test for mpi first and then set
+    # MPI_INCDIR="${mpi}/include" ;
+    # is not necessary
+    
+    passthru = {
+      mpiSupport = mpiSupport;
+      inherit mpi;
+    }; 
+    meta = with stdenv.lib; {
+      description = "Interface to netCDF library (versions 3 and 4) with support for parallel IO";
+      homepage = https://pypi.python.org/pypi/netCDF4;
+      license = licenses.free;  # Mix of license (all MIT* like)
+    };
+  }
+>>>>>>> netcdf4:init at 1.5.1.2
diff --git a/pkgs/development/python-modules/netcdf4/skipDapTest.patch b/pkgs/development/python-modules/netcdf4/skipDapTest.patch
new file mode 100644
index 000000000000..c67402009d11
--- /dev/null
+++ b/pkgs/development/python-modules/netcdf4/skipDapTest.patch
@@ -0,0 +1,60 @@
+Only in netCDF4-1.5.3.new: build
+Only in netCDF4-1.5.3.new: dist
+Only in netCDF4-1.5.3.new/include: constants.pyx
+Only in netCDF4-1.5.3.new: .mypy_cache
+Only in netCDF4-1.5.3.new/netCDF4: _netCDF4.c
+diff -cr netCDF4-1.5.3/netCDF4.egg-info/SOURCES.txt netCDF4-1.5.3.new/netCDF4.egg-info/SOURCES.txt
+*** netCDF4-1.5.3/netCDF4.egg-info/SOURCES.txt	2019-10-21 18:38:19.000000000 +0200
+--- netCDF4-1.5.3.new/netCDF4.egg-info/SOURCES.txt	2020-05-28 00:11:43.559717088 +0200
+***************
+*** 3,8 ****
+--- 3,9 ----
+  Changelog
+  MANIFEST.in
+  README.md
++ nix_run_setup
+  setup.cfg
+  setup.py
+  docs/index.html
+***************
+*** 28,33 ****
+--- 29,35 ----
+  man/nc4tonc3.1
+  man/ncinfo.1
+  netCDF4/__init__.py
++ netCDF4/_netCDF4.c
+  netCDF4/_netCDF4.pyx
+  netCDF4/utils.py
+  netCDF4.egg-info/PKG-INFO
+Only in netCDF4-1.5.3.new: nix_run_setup
+Only in netCDF4-1.5.3.new/test: __pycache__
+diff -cr netCDF4-1.5.3/test/tst_dap.py netCDF4-1.5.3.new/test/tst_dap.py
+*** netCDF4-1.5.3/test/tst_dap.py	2019-10-21 18:38:12.000000000 +0200
+--- netCDF4-1.5.3.new/test/tst_dap.py	2020-05-28 01:12:24.639769308 +0200
+***************
+*** 4,10 ****
+  
+  # test accessing data over http with opendap.
+  
+! URL = "http://remotetest.unidata.ucar.edu/thredds/dodsC/testdods/testData.nc"
+  varname = 'Z_sfc'
+  varmin = 0
+  varmax = 3292
+--- 4,10 ----
+  
+  # test accessing data over http with opendap.
+  
+! URL = "https://remotetest.unidata.ucar.edu/thredds/dodsC/testdods/testData.nc"
+  varname = 'Z_sfc'
+  varmin = 0
+  varmax = 3292
+***************
+*** 18,23 ****
+--- 18,24 ----
+      def tearDown(self):
+          pass
+  
++     @unittest.skip
+      def runTest(self):
+          """testing access of data over http using opendap"""
+          ncfile = netCDF4.Dataset(URL)
