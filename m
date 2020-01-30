From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] WIP: fix xcfun/pyscf
Date: Thu, 30 Jan 2020 16:03:47 +0000
Message-ID: <78872.patch.9d71cdb0c3bf@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/9d71cdb0c3bfa21e95fd054b9570be081aaff0a4
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xcfun/default.nix  | 10 +++--
 .../python-modules/pyscf/default.nix          | 41 ++++++++++++++++---
 2 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/xcfun/default.nix b/pkgs/development/libraries/xcfun/default.nix
index dd2058e5f678..7a7a849858d7 100644
--- a/pkgs/development/libraries/xcfun/default.nix
+++ b/pkgs/development/libraries/xcfun/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , cmake
+, gfortran
 , perl
 , bzip2
 }:
@@ -12,8 +13,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dftlibs";
     repo = pname;
-    rev = "4436c86f905119628a5155c27b347f31d576f5af"; # tip of stable-1.X
-    sha256 = "0b53f11pr0xydiz6hqn0crymahkhrhh5yi96xr8gglj0j8rk7p1v";
+    rev = "355f42497a9cd17d16ae91da1f1aaaf93756ae8b"; # rev recommended by pythonPackages.pyscf: https://sunqm.github.io/pyscf/install.html#installation-without-network
+    sha256 = "09hs8lxks2d98a5q2xky9dz5sfsrxaww3kyryksi9b6l1f1m3hxp";
   };
 
   nativeBuildInputs = [
@@ -21,15 +22,18 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    perl
     bzip2
+    gfortran
+    perl
   ];
 
   cmakeFlags = [
     "-DBUILD_TESTING=1"
     "-DBUILD_SHARED_LIBS=1"
+    "-DXC_MAX_ORDER=3"
   ];
 
+  # TODO: tests are very quick. check it actually does something.
   doCheck = true;
   checkPhase = ''
     # set path for finding libxc.so for tests
diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 74cd825275da..13974d2ba074 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -1,10 +1,12 @@
 { lib
 , buildPythonPackage
+, isPy27
 , fetchFromGitHub
 , cmake
 , openblas
 , libcint
 , libxc
+, xcfun
 , h5py
 , numpy
 , scipy
@@ -15,30 +17,56 @@
 
 buildPythonPackage rec {
   pname = "pyscf";
-  version = "1.7.0";
+  version = "1.6.6";
 
   # must download from GitHub to get the Cmake & C source files
   src = fetchFromGitHub {
     owner = "pyscf";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0gdmc04nr699bq6gkw9isfzahj0k2gqhxnjg6gj9rybmglarkn15";
+    sha256 = "097cm1823r1v3hv7nk3m2k2xg2z4knsczhahxdgipwgrpank8fab";
   };
 
+  disabled = isPy27;
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
     libcint
     libxc
     openblas
+    xcfun
   ];
+
+  prePatch = ''
+    mkdir -p ./pyscf/lib/deps/include ./pyscf/lib/deps/lib
+    ln -s ${lib.strings.makeSearchPath "include" [xcfun] }/xc.h ./pyscf/lib/deps/include/xcfun.h
+    ln -s ${lib.strings.makeLibraryPath [ xcfun ] }/libxc.so ./pyscf/lib/deps/lib/libxcfun.so
+  '';
+
+
   cmakeFlags = [
     # disable rebuilding/downloading the required libraries
     "-DBUILD_LIBCINT=0"
     "-DBUILD_LIBXC=0"
     "-DBUILD_XCFUN=0"
+    "-DENABLE_XCFUN=1"
   ];
-  dontUseCmakeConfigure = true;
+  # Configure CMake to build C files in pyscf/lib
+  preConfigure = ''
+    pushd pyscf/lib
+  '';
+  postConfigure = ''
+    popd
+  '';
+
+  # Build C dependencies
+  preBuild = ''
+    pushd pyscf/lib/build
+    export LD_LIBRARY_PATH=$(pwd)/lib/deps/include:$LD_LIBRARY_PATH
+    make
+    popd
+  '';
 
   propagatedBuildInputs = [
     h5py
@@ -46,7 +74,7 @@ buildPythonPackage rec {
     scipy
   ];
 
-  PYSCF_INC_DIR = lib.strings.makeLibraryPath [ libcint libxc ];
+  PYSCF_INC_DIR = lib.strings.makeLibraryPath [ libcint libxc ] + ":" + lib.strings.makeSearchPath "include" [ xcfun ];
 
   pythonImportsCheck = [ "pyscf" ];
 
@@ -65,9 +93,8 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
-    nosetests \
+    nosetests -vv \
       --where=pyscf \
-      --no-path \
       --exclude-dir=geomopt \
       --exclude-dir=dmrgscf \
       --exclude-dir=fciqmcscf \
@@ -109,6 +136,8 @@ buildPythonPackage rec {
       runHook postCheck
   '';
 
+  # failed tests: test_rsh_df4c_get_jk
+
   meta = with lib; {
     description = "Python-based Simulations of Chemistry Framework";
     longDescription = ''
