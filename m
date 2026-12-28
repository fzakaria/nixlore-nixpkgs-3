From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorrent-rasterbar-1_2_x: switch to cmake build
Date: Mon, 28 Dec 2026 14:46:24 +0000
Message-ID: <608520.patch.0be530ce78b1@nixpkgs.nixlore.dev>
In-Reply-To: <608520@nixpkgs.nixlore.dev>
References: <608520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608520/commits/0be530ce78b1afb3d5ee08fc0850bd0f5b7c1ab4
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libtorrent-rasterbar-1_2_x/package.nix | 137 +++++++++++-------
 .../python-destdir.patch                      |  13 ++
 2 files changed, 98 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 214498b2717a..3d73a4fb7458 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -1,83 +1,119 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  autoreconfHook,
-  zlib,
+  boost-build,
   boost186,
-  openssl,
-  python311,
+  fetchFromGitHub,
+  cctools,
+  cmake,
   libiconv,
-  ncurses,
-  boost-build,
+  openssl,
+  python3,
+  zlib,
 }:
 
 let
+  # nixpkgs-update: no auto update
   version = "1.2.20";
 
   # Make sure we override python, so the correct version is chosen
   # for the bindings, if overridden
-  boostPython = boost186.override (_: {
+  boostPython = boost186.override {
     enablePython = true;
-    python = python311;
-    enableStatic = true;
-    enableShared = false;
-    enableSingleThreaded = false;
-    enableMultiThreaded = true;
-    # So that libraries will be named like 'libboost_system.a' instead
-    # of 'libboost_system-x64.a'.
-    taggedLayout = false;
-  });
-
-  opensslStatic = openssl.override (_: {
-    static = true;
-  });
-
+    python = python3;
+  };
 in
-stdenv.mkDerivation {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rasterbar";
   inherit version;
 
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ImiCxOXIBXJ0L2NdPCVUUd73y6/OekwQZcjChVANc1M=";
   };
 
-  enableParallelBuilding = true;
-
-  env.SETUPTOOLS_USE_DISTUTILS = "stdlib";
-
   nativeBuildInputs = [
-    autoreconfHook
     boost-build
-    pkg-config
-    python311.pkgs.setuptools
+    cmake
+    python3
+    python3.pkgs.setuptools
   ];
 
   buildInputs = [
     boostPython
-    opensslStatic
-    zlib
-    python311
     libiconv
-    ncurses
+    openssl
+    python3
+    zlib
   ];
 
-  preAutoreconf = ''
-    mkdir -p build-aux
-    cp m4/config.rpath build-aux
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    ./python-destdir.patch
+  ];
+
+  postPatch = ''
+    # https://github.com/arvidn/libtorrent/issues/6865
+    substituteInPlace cmake/Modules/GeneratePkgConfig/target-compile-settings.cmake.in \
+      --replace-fail \
+        'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")' \
+        'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")
+         set(_INSTALL_FULL_LIBDIR "@CMAKE_INSTALL_FULL_LIBDIR@")'
+
+    # a: libdir=''${prefix}//nix/store/...
+    # b: libdir=/nix/store/...
+    # https://github.com/NixOS/nixpkgs/issues/144170
+    substituteInPlace cmake/Modules/GeneratePkgConfig/pkg-config.cmake.in \
+      --replace-fail '$'{prefix}/@_INSTALL_LIBDIR@ @_INSTALL_FULL_LIBDIR@
+
+    # egg_info's -b is --tag-build, not --build-base: it appends the source
+    # directory to the version string, which setuptools rejects as not PEP 440
+    substituteInPlace bindings/python/CMakeLists.txt \
+      --replace-fail 'egg_info -b "''${CMAKE_CURRENT_SOURCE_DIR}"' 'egg_info'
 
-  preConfigure = ''
-    configureFlagsArray+=('PYTHON_INSTALL_PARAMS=--prefix=$(DESTDIR)$(prefix) --single-version-externally-managed --record=installed-files.txt')
+    # _PYTHON3_SITE_ARCH is probed with distutils.sysconfig, which no longer
+    # exists in Python > 3.11 (and setuptools 81+ dropped the shim)
+    substituteInPlace bindings/python/CMakeLists.txt \
+      --replace-fail '"''${_PYTHON3_SITE_ARCH}"' '"${python3.sitePackages}"'
+  ''
+  # the python bindings build with b2's darwin toolset, which defaults to g++
+  # and to the GNU libtool that happens to be on PATH;
+  # boostPython is built untagged, the -mt name is MacPorts'
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Jamfile \
+      --replace-fail '<name>boost_system-mt' '<name>boost_system'
+    echo "using darwin : : ${stdenv.cc.targetPrefix}c++ : <archiver>${lib.getExe' cctools "libtool"} ;" > "$NIX_BUILD_TOP/user-config.jam"
+    export BOOST_BUILD_USER_CONFIG="$NIX_BUILD_TOP/user-config.jam"
   '';
 
   postInstall = ''
-    moveToOutput "include" "$dev"
-    moveToOutput "lib/${python311.libPrefix}" "$python"
+    pyDir="$python/${python3.sitePackages}"
+    install -d "$pyDir"
+
+    finalPrefix=''${prefix}
+
+    mapfile -t pyFiles < <(find "$out" \
+      \( -type f -name 'libtorrent*.so' \) \
+      -o -type d -name 'libtorrent*.egg-info' \
+      -o -type d -name 'libtorrent*.dist-info')
+    (( ''${#pyFiles[@]} )) || die "python bindings not found in $out"
+
+    mv -t "$pyDir" -- "''${pyFiles[@]}"
+
+    while IFS= read -r pcFile; do
+      substituteInPlace "$pcFile" --replace-fail "$out" "$finalPrefix"
+
+      if grep -qF -- "$dev" "$pcFile"; then
+        substituteInPlace "$pcFile" --replace-fail "$dev" "$finalPrefix"
+      fi
+
+      moveToOutput "$pcFile" "$dev"
+    done < <(find "$out" -type f -name '*.pc')
   '';
 
   outputs = [
@@ -86,19 +122,16 @@ stdenv.mkDerivation {
     "python"
   ];
 
-  configureFlags = [
-    "--enable-python-binding"
-    "--with-libiconv=yes"
-    "--with-boost=${boostPython.dev}"
-    "--with-boost-libdir=${boostPython.out}/lib"
+  cmakeFlags = [
+    (lib.cmakeBool "python-bindings" true)
+    (lib.cmakeBool "python-install-system-dir" false)
+    (lib.cmakeBool "python-egg-info" true)
   ];
 
   meta = {
     homepage = "https://libtorrent.org/";
     description = "C++ BitTorrent implementation focusing on efficiency and scalability";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin;
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch
new file mode 100644
index 000000000000..d1965bd1fa7a
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/python-destdir.patch
@@ -0,0 +1,13 @@
+diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
+index 4e8ee816b..ff1981d84 100644
+--- a/bindings/python/CMakeLists.txt
++++ b/bindings/python/CMakeLists.txt
+@@ -106,7 +106,7 @@ endif()
+ message(STATUS "Python 3 site packages: ${_PYTHON3_SITE_ARCH}")
+ message(STATUS "Python 3 extension suffix: ${Python3_SOABI}")
+ 
+-install(TARGETS python-libtorrent DESTINATION "${_PYTHON3_SITE_ARCH}")
++install(TARGETS python-libtorrent DESTINATION "\$ENV{DESTDIR}${_PYTHON3_SITE_ARCH}")
+ 
+ if (python-egg-info)
+ 	set(SETUP_PY_IN "${CMAKE_CURRENT_SOURCE_DIR}/setup.py.cmake.in")
