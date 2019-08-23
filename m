From: =?utf-8?q?Markus_M=C3=BCller?= <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] removed the added indentation
Date: Fri, 23 Aug 2019 12:23:29 +0000
Message-ID: <67338.patch.0ece1a3e6bb4@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/0ece1a3e6bb4242c5be45756d72a1a4c35dddc1c
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netcdf4/default.nix        | 108 +++++++++---------
 1 file changed, 54 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 19a595547538..6fd2e09fce6e 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -10,63 +10,63 @@ let
   mpiSupport = (mpi4py != null);
   mpi= if mpiSupport then mpi4py.mpi else null;
 in
-  buildPythonPackage rec {
-    pname = "netCDF4";
-    version = "1.5.3";
-  
-    disabled = isPyPy;
-    
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "2a3ca855848f4bbf07fac366da77a681fcead18c0a8813d91d46302f562dc3be";
-    };
-  
-    checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh ] else []);
-  
-    nativeBuildInputs = [
-      cython 
-    ];
+buildPythonPackage rec {
+  pname = "netCDF4";
+  version = "1.5.3";
+
+  disabled = isPyPy;
   
-    buildInputs = [
-      mpi 
-    ];
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2a3ca855848f4bbf07fac366da77a681fcead18c0a8813d91d46302f562dc3be";
+  };
 
-    propagatedBuildInputs = [
-      cftime
-      numpy
-      zlib
-      netcdf
-      hdf5
-      curl
-      libjpeg
-    ] ++ (if mpiSupport then [mpi4py mpi openssh] else []);
+  checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh ] else []);
 
-    #patches=[./skipDapTest.patch];
-  
-    makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
+  nativeBuildInputs = [
+    cython 
+  ];
 
-    checkPhase= ''
-      cd test
-      rm tst_dap.py # does not fail in the nix-shell  
-      python -m unittest tst_*.py
-    '';
-  
+  buildInputs = [
+    mpi 
+  ];
+
+  propagatedBuildInputs = [
+    cftime
+    numpy
+    zlib
+    netcdf
+    hdf5
+    curl
+    libjpeg
+  ] ++ (if mpiSupport then [mpi4py mpi openssh] else []);
+
+  #patches=[./skipDapTest.patch];
+
+  makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
+
+  checkPhase= ''
+    cd test
+    rm tst_dap.py # does not fail in the nix-shell  
+    python -m unittest tst_*.py
+  '';
+
+
+  # Variables used to configure the build process
+  USE_NCCONFIG="0";
+  HDF5_DIR= lib.getDev hdf5;
+  NETCDF4_DIR="${netcdf}";
+  CURL_DIR="${curl.dev}";
+  JPEG_DIR="${libjpeg.dev}";
   
-    # Variables used to configure the build process
-    USE_NCCONFIG="0";
-    HDF5_DIR= lib.getDev hdf5;
-    NETCDF4_DIR="${netcdf}";
-    CURL_DIR="${curl.dev}";
-    JPEG_DIR="${libjpeg.dev}";
-    
-    passthru = {
-      mpiSupport = mpiSupport;
-      inherit mpi;
-    }; 
+  passthru = {
+    mpiSupport = mpiSupport;
+    inherit mpi;
+  }; 
 
-    meta = with stdenv.lib; {
-      description = "Interface to netCDF library (versions 3 and 4)";
-      homepage = https://pypi.python.org/pypi/netCDF4;
-      license = licenses.free;  # Mix of license (all MIT* like)
-    };
-  }
+  meta = with stdenv.lib; {
+    description = "Interface to netCDF library (versions 3 and 4)";
+    homepage = https://pypi.python.org/pypi/netCDF4;
+    license = licenses.free;  # Mix of license (all MIT* like)
+  };
+}
