From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcomps: init at 0.1.8
Date: Tue, 05 Dec 2017 16:09:38 +0000
Message-ID: <32348.patch.4ae00c2dadcd@nixpkgs.nixlore.dev>
In-Reply-To: <32348@nixpkgs.nixlore.dev>
References: <32348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32348/commits/4ae00c2dadcd58c68d9a9a441c35d490095f10e9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-Python-respect-CMAKE_INSTALL_PREFIX.patch | 51 +++++++++++++++++++
 .../libraries/libcomps/default.nix            | 44 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/libraries/libcomps/0001-Python-respect-CMAKE_INSTALL_PREFIX.patch
 create mode 100644 pkgs/development/libraries/libcomps/default.nix

diff --git a/pkgs/development/libraries/libcomps/0001-Python-respect-CMAKE_INSTALL_PREFIX.patch b/pkgs/development/libraries/libcomps/0001-Python-respect-CMAKE_INSTALL_PREFIX.patch
new file mode 100644
index 000000000000..dfec19af3c9e
--- /dev/null
+++ b/pkgs/development/libraries/libcomps/0001-Python-respect-CMAKE_INSTALL_PREFIX.patch
@@ -0,0 +1,51 @@
+From de8384017bf83798b2578ec588aee7c38c826bae Mon Sep 17 00:00:00 2001
+From: Frederik Rietdijk <fridh@fridh.nl>
+Date: Tue, 5 Dec 2017 16:50:40 +0100
+Subject: [PATCH] Python: respect CMAKE_INSTALL_PREFIX
+
+While packaging I noticed it tried to put the modules in the wrong
+folder.
+---
+ libcomps/src/python/src/python2/CMakeLists.txt | 7 ++++++-
+ libcomps/src/python/src/python3/CMakeLists.txt | 7 ++++++-
+ 2 files changed, 12 insertions(+), 2 deletions(-)
+
+diff --git a/libcomps/src/python/src/python2/CMakeLists.txt b/libcomps/src/python/src/python2/CMakeLists.txt
+index 3ad9e18..a9326fa 100644
+--- a/libcomps/src/python/src/python2/CMakeLists.txt
++++ b/libcomps/src/python/src/python2/CMakeLists.txt
+@@ -1,7 +1,12 @@
+ find_package (PythonLibs 2.6)
+ find_package (PythonInterp 2.6 REQUIRED)
+ 
+-execute_process (COMMAND ${PYTHON_EXECUTABLE} -c "from sys import stdout; from distutils import sysconfig; stdout.write(sysconfig.get_python_lib(True))" OUTPUT_VARIABLE PYTHON_INSTALL_DIR)
++EXECUTE_PROCESS(COMMAND ${PYTHON_EXECUTABLE} -c "
++from sys import stdout
++from distutils import sysconfig
++path=sysconfig.get_python_lib(True, prefix='${CMAKE_INSTALL_PREFIX}')
++stdout.write(path)"
++OUTPUT_VARIABLE PYTHON_INSTALL_DIR)
+ 
+ include_directories(${PYTHON_INCLUDE_PATH})
+ include_directories(${LIBCOMPS_INCLUDE_PATH})
+diff --git a/libcomps/src/python/src/python3/CMakeLists.txt b/libcomps/src/python/src/python3/CMakeLists.txt
+index 7fafa9f..e359092 100644
+--- a/libcomps/src/python/src/python3/CMakeLists.txt
++++ b/libcomps/src/python/src/python3/CMakeLists.txt
+@@ -2,7 +2,12 @@ find_package (PythonLibs 3.0)
+ find_package (PythonInterp 3.0)
+ #add_custom_target(py3-copy)
+ 
+-execute_process (COMMAND ${PYTHON_EXECUTABLE} -c "from sys import stdout; from distutils import sysconfig; stdout.write(sysconfig.get_python_lib(True))" OUTPUT_VARIABLE PYTHON_INSTALL_DIR)
++EXECUTE_PROCESS(COMMAND ${PYTHON_EXECUTABLE} -c "
++from sys import stdout
++from distutils import sysconfig
++path=sysconfig.get_python_lib(True, prefix='${CMAKE_INSTALL_PREFIX}')
++stdout.write(path)"
++OUTPUT_VARIABLE PYTHON_INSTALL_DIR)
+ 
+ include_directories(${PYTHON_INCLUDE_PATH})
+ include_directories(${LIBCOMPS_INCLUDE_PATH})
+-- 
+2.15.0
+
diff --git a/pkgs/development/libraries/libcomps/default.nix b/pkgs/development/libraries/libcomps/default.nix
new file mode 100644
index 000000000000..687fb630cfbc
--- /dev/null
+++ b/pkgs/development/libraries/libcomps/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkgconfig
+, libxml2
+, expat
+, python
+, check
+}:
+
+let
+  pname = "libcomps";
+  version = "0.1.8";
+in stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner  = "rpm-software-management";
+    repo   = pname;
+    rev    = name;
+    sha256 = "0nn9q8hpjcwwrnyf0j6mfkw7rvd7ynbndy18nscn108aqr7nv81l";
+  };
+
+  patches = [
+    ./0001-Python-respect-CMAKE_INSTALL_PREFIX.patch
+  ];
+
+  patchFlags = ["-p2"]; # Because of sourceRoot
+
+  sourceRoot = "${src.name}/${pname}";
+
+  cmakeFlags="-DPYTHON_DESIRED=${stdenv.lib.substring 0 1 python.pythonVersion}";
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [ libxml2 expat python check ];
+
+  meta = with stdenv.lib; {
+    description = "Libcomps is alternative for yum.comps library";
+    homepage = https://github.com/rpm-software-management/libcomps;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 945a03484d34..1b82a1f33cb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9014,6 +9014,8 @@ with pkgs;
 
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
+  libcomps = callPackage ../development/libraries/libcomps { };
+
   libcrafter = callPackage ../development/libraries/libcrafter { };
 
   libcrossguid = callPackage ../development/libraries/libcrossguid { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7059f1749c2c..055bcba7a06e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10404,6 +10404,10 @@ in {
     cudaSupport = pkgs.config.cudaSupport or false;
   };
 
+  libcomps = toPythonModule (pkgs.libcomps.override {
+    inherit python;
+  });
+
   librepo = toPythonModule (pkgs.librepo.override {
     inherit python;
   });
