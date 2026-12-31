From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] [draft] vtk: 9.5.2 -> 9.7.*
Date: Thu, 31 Dec 2026 01:46:29 +0000
Message-ID: <609675.patch.ca1e4469e8a7@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/ca1e4469e8a701e1634fe1d92682841d5e0970d8
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014629.Y8ltqTB9gO3S3Ywq97g1QXwV1LPzgwTUM4ltyx9kpeU@z>

---
 pkgs/by-name/vt/vtk/openvdb-12.patch          |  65 ++++
 pkgs/by-name/vt/vtk/package.nix               | 357 +++++++++++++++++
 pkgs/development/libraries/vtk/default.nix    |  32 --
 pkgs/development/libraries/vtk/generic.nix    | 359 ------------------
 .../rocm-modules/release-attrPaths.json       |   2 -
 pkgs/top-level/aliases.nix                    |   6 +-
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 426 insertions(+), 399 deletions(-)
 create mode 100644 pkgs/by-name/vt/vtk/openvdb-12.patch
 create mode 100644 pkgs/by-name/vt/vtk/package.nix
 delete mode 100644 pkgs/development/libraries/vtk/default.nix
 delete mode 100644 pkgs/development/libraries/vtk/generic.nix

diff --git a/pkgs/by-name/vt/vtk/openvdb-12.patch b/pkgs/by-name/vt/vtk/openvdb-12.patch
new file mode 100644
index 000000000000..ff5350e8744f
--- /dev/null
+++ b/pkgs/by-name/vt/vtk/openvdb-12.patch
@@ -0,0 +1,65 @@
+# Fix vtkNanoVDBWriter with OpenVDB 12+: nanovdb::tools::build namespace and new header paths
+# https://gitlab.kitware.com/vtk/vtk/-/issues/20171
+--- a/IO/NanoVDB/vtkNanoVDBWriter.cxx
++++ b/IO/NanoVDB/vtkNanoVDBWriter.cxx
+@@ -19,8 +19,8 @@
+ #include <string>
+ #include <vector>
+ 
+-#include <nanovdb/util/CreateNanoGrid.h>
+-#include <nanovdb/util/IO.h>
++#include <nanovdb/tools/CreateNanoGrid.h>
++#include <nanovdb/io/IO.h>
+ 
+ VTK_ABI_NAMESPACE_BEGIN
+ namespace
+@@ -216,7 +216,7 @@
+ struct VectorCopyToNanoVDB
+ {
+   template <typename TArray>
+-  void operator()(TArray* sourceArray, nanovdb::build::Vec3fGrid& destGrid, vtkImageData* imageData,
++  void operator()(TArray* sourceArray, nanovdb::tools::build::Vec3fGrid& destGrid, vtkImageData* imageData,
+     int extent[6])
+   {
+     auto accessor = destGrid.getAccessor();
+@@ -241,7 +241,7 @@
+ struct ScalarCopyToNanoVDB
+ {
+   template <typename TArray>
+-  void operator()(TArray* sourceArray, nanovdb::build::FloatGrid& destGrid, vtkImageData* imageData,
++  void operator()(TArray* sourceArray, nanovdb::tools::build::FloatGrid& destGrid, vtkImageData* imageData,
+     int extent[6])
+   {
+     auto accessor = destGrid.getAccessor();
+@@ -300,7 +300,7 @@
+ 
+       if (numberOfComponents == 3)
+       {
+-        nanovdb::build::Vec3fGrid vectorGrid(
++        nanovdb::tools::build::Vec3fGrid vectorGrid(
+           nanovdb::Vec3f(0.0f, 0.0f, 0.0f), gridName, nanovdb::GridClass::Staggered);
+         vectorGrid.mMap = gridMap;
+ 
+@@ -310,11 +310,11 @@
+         {
+           vectorCopyFunctor(data, vectorGrid, imageData, extent);
+         }
+-        handles.emplace_back(nanovdb::createNanoGrid(vectorGrid));
++        handles.emplace_back(nanovdb::tools::createNanoGrid(vectorGrid));
+       }
+       else
+       {
+-        nanovdb::build::FloatGrid scalarGrid(0.0f, gridName, nanovdb::GridClass::FogVolume);
++        nanovdb::tools::build::FloatGrid scalarGrid(0.0f, gridName, nanovdb::GridClass::FogVolume);
+         scalarGrid.mMap = gridMap;
+ 
+         using ScalarCopyDispatch = vtkArrayDispatch::DispatchByValueType<vtkArrayDispatch::Reals>;
+@@ -323,7 +323,7 @@
+         {
+           scalarCopyFunctor(data, scalarGrid, imageData, extent);
+         }
+-        handles.emplace_back(nanovdb::createNanoGrid(scalarGrid));
++        handles.emplace_back(nanovdb::tools::createNanoGrid(scalarGrid));
+       }
+     }
+   }
diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix
new file mode 100644
index 000000000000..89e79f669119
--- /dev/null
+++ b/pkgs/by-name/vt/vtk/package.nix
@@ -0,0 +1,357 @@
+{
+  lib,
+  newScope,
+  stdenv,
+  fetchurl,
+  cmake,
+  ninja,
+  pkg-config,
+
+  # common dependencies
+  tk,
+  mpi,
+  python3Packages,
+  conduit,
+  catalyst,
+  cli11,
+  boost,
+  eigen,
+  verdict,
+  fast-float,
+
+  # common data libraries
+  lz4,
+  xz,
+  zlib,
+  pugixml,
+  expat,
+  jsoncpp,
+  libxml2,
+  exprtk,
+  utf8cpp,
+  libarchive,
+  nlohmann_json,
+
+  # filters
+  openturns,
+  openslide,
+  onnxruntime,
+
+  # io modules
+  cgns,
+  adios2,
+  liblas,
+  gdal,
+  pdal,
+  alembic,
+  imath,
+  openvdb,
+  c-blosc,
+  unixodbc,
+  libpq,
+  libmysqlclient,
+  ffmpeg,
+  libjpeg,
+  libpng,
+  libtiff,
+  proj,
+  sqlite,
+  libogg,
+  libharu,
+  libtheora,
+  hdf5,
+  netcdf,
+  opencascade-occt,
+  openusd,
+
+  # threading
+  onetbb,
+  llvmPackages,
+
+  # rendering
+  viskores,
+  freetype,
+  fontconfig,
+  libx11,
+  libxfixes,
+  libxrender,
+  libxcursor,
+  gl2ps,
+  libGL,
+  qt6,
+
+  # custom options
+  withQt6 ? false,
+  # To avoid conflicts between the propagated vtkPackages.hdf5
+  # and the input hdf5 used by most downstream packages,
+  # we set mpiSupport to false by default.
+  mpiSupport ? false,
+  pythonSupport ? false,
+
+  # passthru.tests
+  testers,
+}:
+let
+  vtkPackages = lib.makeScope newScope (self: {
+    inherit
+      mpi
+      mpiSupport
+      python3Packages
+      pythonSupport
+      ;
+
+    hdf5 = hdf5.override {
+      inherit mpi mpiSupport;
+      cppSupport = !mpiSupport;
+    };
+    netcdf = self.callPackage netcdf.override { };
+    conduit = self.callPackage conduit.override { };
+    catalyst = self.callPackage catalyst.override { };
+    adios2 = self.callPackage adios2.override { };
+    cgns = self.callPackage cgns.override { };
+    viskores = self.callPackage viskores.override { };
+    gdal = self.callPackage gdal.override { useMinimalFeatures = true; };
+    pdal = self.callPackage pdal.override { };
+    # vtk fail to configure with openusd with materialX support
+    # see https://github.com/AcademySoftwareFoundation/MaterialX/pull/2752
+    openusd = openusd.override { withMaterialX = false; };
+  });
+  vtkBool = feature: bool: lib.cmakeFeature feature "${if bool then "YES" else "NO"}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vtk";
+  version = "9.7.3";
+
+  src = fetchurl {
+    url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTK-${finalAttrs.version}.tar.gz";
+    hash = "sha256-IHcVagRkOCs26IzxBeisghF6xl6n3DF8BecEgKKN8n0=";
+  };
+
+  patches = [
+    ./openvdb-12.patch
+  ];
+
+  # 1. The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
+  #    exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
+  #    Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
+  # 2. Remove VTK's outdated FindHDF5.cmake patch which does not recognize HDF5_PROVIDES_PARALLEL
+  #    introduced in HDF5 >= 2.0, so CMake's own FindHDF5.cmake is used instead.
+  postPatch = ''
+    substituteInPlace \
+      ThirdParty/pegtl/vtk.module \
+      ThirdParty/pegtl/vtkpegtl/CMakeLists.txt \
+      Common/DataModel/vtk.module \
+      IO/MotionFX/vtk.module \
+      --replace-fail \
+        "VTK::pegtl" \
+        "VTK::vtkpegtl"
+
+    rm CMake/patches/99/FindHDF5.cmake
+    substituteInPlace CMake/vtkInstallCMakePackage.cmake \
+      --replace-fail "  patches/99/FindHDF5.cmake" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config # required for finding MySQL
+  ]
+  ++ lib.optionals pythonSupport [
+    python3Packages.python
+    python3Packages.pythonRecompileBytecodeHook
+  ]
+  ++ lib.optional (
+    pythonSupport && stdenv.buildPlatform == stdenv.hostPlatform
+  ) python3Packages.pythonImportsCheckHook;
+
+  buildInputs = [
+    liblas
+    alembic
+    imath
+    c-blosc
+    unixodbc
+    libpq
+    libmysqlclient
+    ffmpeg
+    opencascade-occt
+    fontconfig
+    openturns
+    libarchive
+    libGL
+    openvdb
+    onnxruntime
+    vtkPackages.gdal
+    vtkPackages.pdal
+    vtkPackages.openusd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libxfixes
+    libxrender
+  ]
+  ++ lib.optional mpiSupport mpi
+  ++ lib.optional pythonSupport tk;
+
+  # propagated by vtk-config.cmake
+  propagatedBuildInputs = [
+    eigen
+    boost
+    verdict
+    fast-float
+    freetype
+    lz4
+    xz
+    zlib
+    expat
+    exprtk
+    pugixml
+    jsoncpp
+    libxml2
+    utf8cpp
+    nlohmann_json
+    libjpeg
+    libpng
+    libtiff
+    proj
+    sqlite
+    libogg
+    libharu
+    libtheora
+    cli11
+    openslide
+    onetbb
+    vtkPackages.hdf5
+    vtkPackages.cgns
+    vtkPackages.adios2
+    vtkPackages.netcdf
+    vtkPackages.conduit
+    vtkPackages.catalyst
+    vtkPackages.viskores
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxcursor
+    gl2ps
+  ]
+  ++ lib.optionals withQt6 [ qt6.qttools ]
+  # create meta package providing dist-info for python3Packages.vtk that common cmake build does not do
+  ++ lib.optionals pythonSupport [
+    (python3Packages.mkPythonMetaPackage {
+      inherit (finalAttrs) pname version meta;
+      dependencies =
+        with python3Packages;
+        [
+          numpy
+          matplotlib
+        ]
+        ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
+    })
+  ];
+
+  cmakeFlags = [
+    # During installPhase, keep rpath that came from target_link_libraries() of imported targets.
+    # Typically libgeotiff,liblaszip propagated from liblas and libmariadb found by pkg-config.
+    (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
+    # Required for locating the FindOpenVDB.cmake module
+    # TODO: Add a setup hook in openvdb to append CMAKE_MODULE_PATH to cmakeFlagsArray
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${lib.getDev openvdb}/lib/cmake/OpenVDB")
+    (lib.cmakeFeature "OpenVDB_CMAKE_PATH" "${lib.getDev openvdb}/lib/cmake/OpenVDB")
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+
+    # vtk common configure options
+    (lib.cmakeBool "VTK_DISPATCH_SOA_ARRAYS" true)
+    (lib.cmakeBool "VTK_ENABLE_CATALYST" true)
+    (lib.cmakeBool "VTK_WRAP_SERIALIZATION" true)
+    (lib.cmakeBool "VTK_BUILD_ALL_MODULES" true)
+    (lib.cmakeBool "VTK_ENABLE_REMOTE_MODULES" false)
+    (lib.cmakeBool "VTK_VERSIONED_INSTALL" false)
+    (lib.cmakeBool "VTK_SMP_ENABLE_OPENMP" true)
+    (lib.cmakeFeature "VTK_SMP_IMPLEMENTATION_TYPE" "TBB")
+
+    # use system packages if possible
+    (lib.cmakeBool "VTK_USE_EXTERNAL" true)
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_vtkpegtl" false) # required version incompatible
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fides" false) # missing in nixpkgs
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_ioss" false) # missing in nixpkgs
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_token" false) # missing in nixpkgs
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fmt" false) # prefer vendored fmt
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_scn" false) # missing in nixpkgs
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_gl2ps" stdenv.hostPlatform.isLinux) # external gl2ps causes failure linking to macOS OpenGL.framework
+
+    # IO
+    (vtkBool "VTK_MODULE_ENABLE_VTK_IOIFC" false) # ifcopenshell is broken on Darwin and depends on serial hdf5
+
+    # Rendering
+    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingRayTracing" false) # ospray
+    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingOpenXR" false) # openxr
+    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingOpenVR" false) # openvr
+    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingAnari" false) # anari
+
+    # withQt6
+    (vtkBool "VTK_GROUP_ENABLE_Qt" withQt6)
+    (lib.cmakeFeature "VTK_QT_VERSION" "6")
+
+    # pythonSupport
+    (lib.cmakeBool "VTK_USE_TK" pythonSupport)
+    (vtkBool "VTK_GROUP_ENABLE_Tk" pythonSupport)
+    (lib.cmakeBool "VTK_WRAP_PYTHON" pythonSupport)
+    (lib.cmakeBool "VTK_BUILD_PYI_FILES" pythonSupport)
+
+    # mpiSupport
+    (lib.cmakeBool "VTK_USE_MPI" mpiSupport)
+    (vtkBool "VTK_GROUP_ENABLE_MPI" mpiSupport)
+  ];
+
+  pythonImportsCheck = [ "vtk" ];
+
+  dontWrapQtApps = true;
+
+  postFixup =
+    # Remove thirdparty find module that have been provided in nixpkgs.
+    ''
+      rm -rf $out/lib/cmake/vtk/patches
+      rm $out/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
+    ''
+    # libvtkglad.so will find and load libGL.so at runtime.
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${lib.getLib libGL}/lib $out/lib/libvtkglad.so
+    '';
+
+  passthru = {
+    inherit
+      pythonSupport
+      mpiSupport
+      ;
+
+    vtkPackages = vtkPackages.overrideScope (
+      final: prev: {
+        vtk = finalAttrs.finalPackage;
+      }
+    );
+
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+        nativeBuildInputs = lib.optionals withQt6 [
+          qt6.wrapQtAppsHook
+        ];
+      };
+    };
+  };
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = {
+    description = "Open source libraries for 3D computer graphics, image processing and visualization";
+    homepage = "https://www.vtk.org/";
+    changelog = "https://docs.vtk.org/en/latest/release_details/${lib.versions.majorMinor finalAttrs.version}.html";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+    platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "VTK" ];
+  };
+})
diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
deleted file mode 100644
index 6f846c8eedca..000000000000
--- a/pkgs/development/libraries/vtk/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  callPackage,
-  fetchpatch,
-}:
-let
-  mkVtk = initArgs: callPackage (import ./generic.nix initArgs) { };
-in
-{
-  vtk_9_5 = mkVtk {
-    version = "9.5.2";
-    sourceSha256 = "sha256-zuZLmNJw/3MC2vHvE0WN/11awey0XUdyODX399ViyYk=";
-    patches = [
-      (fetchpatch {
-        name = "fix-gdal-3.13-const-conversion.patch";
-        url = "https://github.com/Kitware/VTK/commit/2395603fdddc40c29efc64c632ae98225ca2a58e.patch";
-        hash = "sha256-Gcnt1JXWPkhfNLhtk9SXYqx/0cLkjO4xiRfR8YiaY8I=";
-      })
-    ];
-  };
-
-  vtk_9_6 = mkVtk {
-    version = "9.6.2";
-    sourceSha256 = "sha256-rtEs7BKpYJF5v2YykHAmZifKZCRKEIVqRSsqF/+wSh0=";
-    patches = [
-      (fetchpatch {
-        name = "fix-gdal-3.13-const-conversion.patch";
-        url = "https://github.com/Kitware/VTK/commit/2395603fdddc40c29efc64c632ae98225ca2a58e.patch";
-        hash = "sha256-Gcnt1JXWPkhfNLhtk9SXYqx/0cLkjO4xiRfR8YiaY8I=";
-      })
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
deleted file mode 100644
index 8e8cf4acbb2a..000000000000
--- a/pkgs/development/libraries/vtk/generic.nix
+++ /dev/null
@@ -1,359 +0,0 @@
-{
-  version,
-  sourceSha256,
-  patches ? [ ],
-}:
-{
-  lib,
-  newScope,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-
-  # common dependencies
-  tk,
-  mpi,
-  python3Packages,
-  catalyst,
-  cli11,
-  boost,
-  eigen,
-  verdict,
-  double-conversion,
-
-  # common data libraries
-  lz4,
-  xz,
-  zlib,
-  pugixml,
-  expat,
-  jsoncpp,
-  libxml2,
-  exprtk,
-  utf8cpp,
-  libarchive,
-  nlohmann_json,
-
-  # filters
-  openturns,
-  openslide,
-  onnxruntime,
-
-  # io modules
-  cgns,
-  adios2,
-  liblas,
-  gdal,
-  pdal,
-  alembic,
-  imath,
-  openvdb,
-  c-blosc,
-  unixodbc,
-  libpq,
-  libmysqlclient,
-  ffmpeg,
-  libjpeg,
-  libpng,
-  libtiff,
-  proj,
-  sqlite,
-  libogg,
-  libharu,
-  libtheora,
-  hdf5,
-  netcdf,
-  opencascade-occt,
-  openusd,
-
-  # threading
-  onetbb,
-  llvmPackages,
-
-  # rendering
-  viskores,
-  freetype,
-  fontconfig,
-  libx11,
-  libxfixes,
-  libxrender,
-  libxcursor,
-  gl2ps,
-  libGL,
-  qt6,
-
-  # custom options
-  withQt6 ? false,
-  # To avoid conflicts between the propagated vtkPackages.hdf5
-  # and the input hdf5 used by most downstream packages,
-  # we set mpiSupport to false by default.
-  mpiSupport ? false,
-  pythonSupport ? false,
-
-  # passthru.tests
-  testers,
-}:
-let
-  vtkPackages = lib.makeScope newScope (self: {
-    inherit
-      mpi
-      mpiSupport
-      python3Packages
-      pythonSupport
-      ;
-
-    hdf5 = hdf5.override {
-      inherit mpi mpiSupport;
-      cppSupport = !mpiSupport;
-      apiVersion = "v114";
-    };
-    netcdf = self.callPackage netcdf.override { };
-    catalyst = self.callPackage catalyst.override { };
-    adios2 = self.callPackage adios2.override { };
-    cgns = self.callPackage cgns.override { };
-    viskores = self.callPackage viskores.override { };
-    gdal = self.callPackage gdal.override { useMinimalFeatures = true; };
-    pdal = self.callPackage pdal.override { };
-    # vtk fail to configure with openusd with materialX support
-    # see https://github.com/AcademySoftwareFoundation/MaterialX/pull/2752
-    openusd = openusd.override { withMaterialX = false; };
-  });
-  vtkBool = feature: bool: lib.cmakeFeature feature "${if bool then "YES" else "NO"}";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vtk";
-  inherit version patches;
-
-  # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
-  # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
-  # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
-  postPatch = ''
-    substituteInPlace ThirdParty/hdf5/CMakeLists.txt \
-      --replace-fail 'HDF5_IS_PARALLEL' 'HDF5_PROVIDES_PARALLEL'
-  ''
-  + lib.optionalString (lib.versionAtLeast version "9.6") ''
-    substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
-      --replace-fail \
-        "VTK::pegtl" \
-        "VTK::vtkpegtl"
-    substituteInPlace ThirdParty/pegtl/vtkpegtl/CMakeLists.txt \
-      --replace-fail \
-        "target_compile_features(pegtl" \
-        "target_compile_features(vtkpegtl"
-  '';
-
-  src = fetchurl {
-    url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTK-${finalAttrs.version}.tar.gz";
-    hash = sourceSha256;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config # required for finding MySQl
-  ]
-  ++ lib.optionals pythonSupport [
-    python3Packages.python
-    python3Packages.pythonRecompileBytecodeHook
-  ]
-  ++ lib.optional (
-    pythonSupport && stdenv.buildPlatform == stdenv.hostPlatform
-  ) python3Packages.pythonImportsCheckHook;
-
-  buildInputs = [
-    liblas
-    alembic
-    imath
-    c-blosc
-    unixodbc
-    libpq
-    libmysqlclient
-    ffmpeg
-    opencascade-occt
-    fontconfig
-    openturns
-    libarchive
-    libGL
-    openvdb
-    vtkPackages.gdal
-    vtkPackages.pdal
-  ]
-  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "9.6.0") [
-    vtkPackages.openusd
-    onnxruntime
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libxfixes
-    libxrender
-    libxcursor
-  ]
-  ++ lib.optional mpiSupport mpi
-  ++ lib.optional pythonSupport tk;
-
-  # propagated by vtk-config.cmake
-  propagatedBuildInputs = [
-    eigen
-    boost
-    verdict
-  ]
-  ++ lib.optionals (lib.versionOlder finalAttrs.version "9.6.0") [
-    double-conversion
-  ]
-  ++ [
-    freetype
-    lz4
-    xz
-    zlib
-    expat
-    exprtk
-    pugixml
-    jsoncpp
-    libxml2
-    utf8cpp
-    nlohmann_json
-    libjpeg
-    libpng
-    libtiff
-    proj
-    sqlite
-    libogg
-    libharu
-    libtheora
-    cli11
-    openslide
-    onetbb
-    vtkPackages.hdf5
-    vtkPackages.cgns
-    vtkPackages.adios2
-    vtkPackages.netcdf
-    vtkPackages.catalyst
-    vtkPackages.viskores
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    llvmPackages.openmp
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libx11
-    gl2ps
-  ]
-  ++ lib.optionals ((lib.versionAtLeast finalAttrs.version "9.6.0") && stdenv.hostPlatform.isLinux) [
-    libxcursor
-  ]
-  ++ lib.optionals withQt6 [ qt6.qttools ]
-  # create meta package providing dist-info for python3Packages.vtk that common cmake build does not do
-  ++ lib.optionals pythonSupport [
-    (python3Packages.mkPythonMetaPackage {
-      inherit (finalAttrs) pname version meta;
-      dependencies =
-        with python3Packages;
-        [
-          numpy
-          matplotlib
-        ]
-        ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
-    })
-  ];
-
-  cmakeFlags = [
-    # During installPhase, keep rpath that came from target_link_libraries() of imported targets.
-    # Typically libgeotiff,liblaszip propagated from liblas and libmariadb found by pkg-config.
-    (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
-    # Required for locating the findOpenVDB.cmake module
-    # TODO: Add a setup hook in openvdb to append CMAKE_MODULE_PATH to cmakeFlagsArray
-    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${lib.getDev openvdb}/lib/cmake/OpenVDB")
-    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-
-    # vtk common configure options
-    (lib.cmakeBool "VTK_DISPATCH_SOA_ARRAYS" true)
-    (lib.cmakeBool "VTK_ENABLE_CATALYST" true)
-    (lib.cmakeBool "VTK_WRAP_SERIALIZATION" true)
-    (lib.cmakeBool "VTK_BUILD_ALL_MODULES" true)
-    (lib.cmakeBool "VTK_VERSIONED_INSTALL" false)
-    (lib.cmakeBool "VTK_SMP_ENABLE_OPENMP" true)
-    (lib.cmakeFeature "VTK_SMP_IMPLEMENTATION_TYPE" "TBB")
-
-    # use system packages if possible
-    (lib.cmakeBool "VTK_USE_EXTERNAL" true)
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fast_float" false) # required version incompatible
-    # required version incompatible
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_${if lib.versionAtLeast version "9.6" then "vtkpegtl" else "pegtl"}" false)
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_ioss" false) # missing in nixpkgs
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_token" false) # missing in nixpkgs
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fmt" false) # prefer vendored fmt
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_scn" false) # missing in nixpkgs
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_gl2ps" stdenv.hostPlatform.isLinux) # external gl2ps causes failure linking to macOS OpenGL.framework
-
-    # Rendering
-    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingRayTracing" false) # ospray
-    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingOpenXR" false) # openxr
-    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingOpenVR" false) # openvr
-    (vtkBool "VTK_MODULE_ENABLE_VTK_RenderingAnari" false) # anari
-
-    # withQt6
-    (vtkBool "VTK_GROUP_ENABLE_Qt" withQt6)
-    (lib.cmakeFeature "VTK_QT_VERSION" "Auto") # will search for Qt6 first
-
-    # pythonSupport
-    (lib.cmakeBool "VTK_USE_TK" pythonSupport)
-    (vtkBool "VTK_GROUP_ENABLE_Tk" pythonSupport)
-    (lib.cmakeBool "VTK_WRAP_PYTHON" pythonSupport)
-    (lib.cmakeBool "VTK_BUILD_PYI_FILES" pythonSupport)
-    (lib.cmakeFeature "VTK_PYTHON_VERSION" "3")
-
-    # mpiSupport
-    (lib.cmakeBool "VTK_USE_MPI" mpiSupport)
-    (vtkBool "VTK_GROUP_ENABLE_MPI" mpiSupport)
-  ];
-
-  pythonImportsCheck = [ "vtk" ];
-
-  dontWrapQtApps = true;
-
-  postFixup =
-    # Remove thirdparty find module that have been provided in nixpkgs.
-    ''
-      rm -rf $out/lib/cmake/vtk/patches
-      rm $out/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
-    ''
-    # libvtkglad.so will find and load libGL.so at runtime.
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      patchelf --add-rpath ${lib.getLib libGL}/lib $out/lib/libvtkglad.so
-    '';
-
-  passthru = {
-    inherit
-      pythonSupport
-      mpiSupport
-      ;
-
-    vtkPackages = vtkPackages.overrideScope (
-      final: prev: {
-        vtk = finalAttrs.finalPackage;
-      }
-    );
-
-    tests = {
-      cmake-config = testers.hasCmakeConfigModules {
-        package = finalAttrs.finalPackage;
-        nativeBuildInputs = lib.optionals withQt6 [
-          qt6.wrapQtAppsHook
-        ];
-      };
-    };
-  };
-
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  meta = {
-    description = "Open source libraries for 3D computer graphics, image processing and visualization";
-    homepage = "https://www.vtk.org/";
-    changelog = "https://docs.vtk.org/en/latest/release_details/${lib.versions.majorMinor finalAttrs.version}.html";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ qbisi ];
-    platforms = lib.platforms.unix;
-    cmakeConfigModules = [ "VTK" ];
-  };
-})
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index 9b52c5011544..463ba4be639e 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -675,8 +675,6 @@
     "vtk-dicom",
     "vtk-full",
     "vtkWithQt6",
-    "vtk_9_5",
-    "vtk_9_6",
     "wannier90",
     "whisper-cpp",
     "whisper-cpp-vulkan",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 728d84562df5..3d3da30af89a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3044,8 +3044,10 @@ mapAliases {
   voxelands = throw "'voxelands' has been removed due to lack of upstream maintenance"; # Added 2025-08-30
   vpWithSixel = throw "'vpWithSixel' has been removed as vp switched to SDL2 which does not support sixel"; # Added 2026-02-06
   vrcadvert = throw "'vrcadvert' has been removed as its primary consumer 'oscavmgr' no longer needs it"; # Added 2026-12-26
-  vtk_9 = warnAlias "'vtk_9' has been renamed to 'vtk_9_5'" vtk_9_5; # Added 2025-07-18
-  vtk_9_egl = warnAlias "'vtk_9_5' now build with egl support by default, so `vtk_9_egl` is deprecated, consider using 'vtk_9_5' instead." vtk_9_5; # Added 2025-07-18
+  vtk_9 = warnAlias "'vtk_9' has been renamed to 'vtk'" vtk; # Added 2025-07-18
+  vtk_9_5 = warnAlias "'vtk_9_5' has been renamed to 'vtk'" vtk; # Added 2026-12-23
+  vtk_9_6 = warnAlias "'vtk_9_6' has been renamed to 'vtk'" vtk; # Added 2026-12-23
+  vtk_9_egl = warnAlias "'vtk' now builds with egl support by default, so `vtk_9_egl` is deprecated, consider using 'vtk' instead." vtk; # Added 2025-07-18
   vtk_9_withQt5 = throw "'vtk_9_withQt5' has been removed, Consider using 'vtkWithQt6' instead."; # Added 2025-07-18
   vtkWithQt5 = throw "'vtkWithQt5' has been removed. Consider using 'vtkWithQt6' instead."; # Added 2025-09-06
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c1e7a295295..75abec8da2d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6048,10 +6048,6 @@ with pkgs;
     gtkVersion = "4";
   };
 
-  inherit (callPackage ../development/libraries/vtk { }) vtk_9_5 vtk_9_6;
-
-  vtk = vtk_9_5;
-
   vtk-full = vtk.override {
     withQt6 = true;
     mpiSupport = true;
