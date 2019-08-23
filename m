From: =?utf-8?q?Markus_M=C3=BCller?= <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] hopefully addressed all the comments
Date: Fri, 23 Aug 2019 12:23:28 +0000
Message-ID: <67338.patch.60b0d15d72fe@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/60b0d15d72fe4c2eaf9c18e9ffff9d610b870b4f
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netcdf4/default.nix        | 18 +++---
 .../python-modules/netcdf4/skipDapTest.patch  | 60 -------------------
 2 files changed, 9 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/netcdf4/skipDapTest.patch

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index a33cb759ea6a..19a595547538 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -21,13 +21,16 @@ in
       sha256 = "2a3ca855848f4bbf07fac366da77a681fcead18c0a8813d91d46302f562dc3be";
     };
   
-    checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh mpi] else []);
+    checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh ] else []);
   
-    buildInputs = [
+    nativeBuildInputs = [
       cython 
-      mpi 
     ];
   
+    buildInputs = [
+      mpi 
+    ];
+
     propagatedBuildInputs = [
       cftime
       numpy
@@ -38,14 +41,13 @@ in
       libjpeg
     ] ++ (if mpiSupport then [mpi4py mpi openssh] else []);
 
-    patches=[./skipDapTest.patch];
+    #patches=[./skipDapTest.patch];
   
     makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
-      makeFlagsArray+=( CC=mpicc CXX=mpicxx )
-    '' else "";
 
     checkPhase= ''
       cd test
+      rm tst_dap.py # does not fail in the nix-shell  
       python -m unittest tst_*.py
     '';
   
@@ -56,14 +58,12 @@ in
     NETCDF4_DIR="${netcdf}";
     CURL_DIR="${curl.dev}";
     JPEG_DIR="${libjpeg.dev}";
-    #  test for mpi first and then set
-    # MPI_INCDIR="${mpi}/include" ;
-    # is not necessary
     
     passthru = {
       mpiSupport = mpiSupport;
       inherit mpi;
     }; 
+
     meta = with stdenv.lib; {
       description = "Interface to netCDF library (versions 3 and 4)";
       homepage = https://pypi.python.org/pypi/netCDF4;
diff --git a/pkgs/development/python-modules/netcdf4/skipDapTest.patch b/pkgs/development/python-modules/netcdf4/skipDapTest.patch
deleted file mode 100644
index c67402009d11..000000000000
--- a/pkgs/development/python-modules/netcdf4/skipDapTest.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-Only in netCDF4-1.5.3.new: build
-Only in netCDF4-1.5.3.new: dist
-Only in netCDF4-1.5.3.new/include: constants.pyx
-Only in netCDF4-1.5.3.new: .mypy_cache
-Only in netCDF4-1.5.3.new/netCDF4: _netCDF4.c
-diff -cr netCDF4-1.5.3/netCDF4.egg-info/SOURCES.txt netCDF4-1.5.3.new/netCDF4.egg-info/SOURCES.txt
-*** netCDF4-1.5.3/netCDF4.egg-info/SOURCES.txt	2019-10-21 18:38:19.000000000 +0200
---- netCDF4-1.5.3.new/netCDF4.egg-info/SOURCES.txt	2020-05-28 00:11:43.559717088 +0200
-***************
-*** 3,8 ****
---- 3,9 ----
-  Changelog
-  MANIFEST.in
-  README.md
-+ nix_run_setup
-  setup.cfg
-  setup.py
-  docs/index.html
-***************
-*** 28,33 ****
---- 29,35 ----
-  man/nc4tonc3.1
-  man/ncinfo.1
-  netCDF4/__init__.py
-+ netCDF4/_netCDF4.c
-  netCDF4/_netCDF4.pyx
-  netCDF4/utils.py
-  netCDF4.egg-info/PKG-INFO
-Only in netCDF4-1.5.3.new: nix_run_setup
-Only in netCDF4-1.5.3.new/test: __pycache__
-diff -cr netCDF4-1.5.3/test/tst_dap.py netCDF4-1.5.3.new/test/tst_dap.py
-*** netCDF4-1.5.3/test/tst_dap.py	2019-10-21 18:38:12.000000000 +0200
---- netCDF4-1.5.3.new/test/tst_dap.py	2020-05-28 01:12:24.639769308 +0200
-***************
-*** 4,10 ****
-  
-  # test accessing data over http with opendap.
-  
-! URL = "http://remotetest.unidata.ucar.edu/thredds/dodsC/testdods/testData.nc"
-  varname = 'Z_sfc'
-  varmin = 0
-  varmax = 3292
---- 4,10 ----
-  
-  # test accessing data over http with opendap.
-  
-! URL = "https://remotetest.unidata.ucar.edu/thredds/dodsC/testdods/testData.nc"
-  varname = 'Z_sfc'
-  varmin = 0
-  varmax = 3292
-***************
-*** 18,23 ****
---- 18,24 ----
-      def tearDown(self):
-          pass
-  
-+     @unittest.skip
-      def runTest(self):
-          """testing access of data over http using opendap"""
-          ncfile = netCDF4.Dataset(URL)
