From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] labplot: add missing deps; enable tests; add options per optional deps/feature; update meta
Date: Fri, 18 Sep 2026 12:34:48 +0000
Message-ID: <564576.patch.e3bcb533614d@nixpkgs.nixlore.dev>
In-Reply-To: <564576@nixpkgs.nixlore.dev>
References: <564576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564576/commits/e3bcb533614d4baed88e8071e9290d07ea7a84e7
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labplot/package.nix | 286 +++++++++++++++++++++++-----
 1 file changed, 242 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/la/labplot/package.nix b/pkgs/by-name/la/labplot/package.nix
index d6653ae80ffd..15180abe9b6b 100644
--- a/pkgs/by-name/la/labplot/package.nix
+++ b/pkgs/by-name/la/labplot/package.nix
@@ -5,24 +5,95 @@
   cmake,
   pkg-config,
   kdePackages,
-  qt6,
   shared-mime-info,
   bison,
-  flex,
-
   gsl,
+  zlib,
+  glibcLocales,
+  writableTmpDirAsHomeHook,
+  which,
+  tzdata,
 
-  poppler,
+  # Support for importing legacy Origin (.opj) project files
+  withLiborigin ? true,
+  liborigin,
+
+  # Cantor backend integration for notebook-style computation
+  withCantor ? true,
+  # FFTW-based Fourier transform support
+  withFftw ? true,
   fftw,
+
+  # HDF5 file format import/export
+  withHdf5 ? true,
   hdf5,
+
+  # NetCDF file format import/export
+  withNetcdf ? true,
   netcdf,
+
+  # Live data support via MQTT
+  withMqtt ? true,
+  # Live data support via serial port devices
+  withQtSerialPort ? true,
+  # SVG import/rendering support
+  withQtSvg ? true,
+
+  # FITS (Flexible Image Transport System) astronomical data format support
+  withFits ? true,
   cfitsio,
+
+  # libcerf special functions (complex error function, etc.) for fitting
+  withLibcerf ? true,
   libcerf,
-  zlib,
+
+  # MCAP file format support (robotics logging format)
+  withMcap ? true,
+  zstd,
+
+  # Support for reading CERN ROOT (TH1 histogram) files, which are
+  # compressed with zlib or lz4
+  withRoot ? true,
   lz4,
+
+  # ReadStat support for reading SPSS/SAS/Stata files; disabled by default on FreeBSD
+  withReadstat ? !stdenv.hostPlatform.isFreeBSD,
   readstat,
+
+  # Excel (.xlsx) file format support
+  withXlsx ? true,
+
+  # MAT file format (MATLAB) support
+  withMatio ? true,
   matio,
+
+  # Discount Markdown rendering support (e.g. for notes)
+  withDiscount ? true,
   discount,
+
+  # Orcus library support for importing ODS (OpenDocument Spreadsheet) files
+  withOrcus ? true,
+  liborcus,
+  libixion,
+  boost,
+
+  # Eigen3 linear algebra library support
+  withEigen ? true,
+  eigen,
+
+  # Vector BLF (Binary Logging Format) support for automotive CAN bus data
+  withVectorBlf ? true,
+  vector-blf,
+  dbc-parser-cpp,
+
+  # Apache Arrow / Parquet support
+  withParquet ? true,
+  arrow-cpp,
+
+  # Python scripting via PySide6
+  withPythonScripting ? true,
+  python3Packages,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,9 +105,34 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-22T4hEYHqz/JOHNcGy9A4gDkVlERUy1LihCI8mwsB+g=";
   };
 
-  cmakeFlags = [
-    "-DQT_FIND_PRIVATE_MODULES=ON"
-  ];
+  postPatch = ''
+    # Prevent bundled 3rdparty/liborigin headers from shadowing system liborigin headers
+    # (CMake sorts in-source include paths before external ones, causing an ABI mismatch SIGSEGV)
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail \
+        ' ''${LIBORIGIN_INCLUDE_DIR} "''${CMAKE_CURRENT_SOURCE_DIR}/3rdparty/liborigin"' \
+        ' ''${LIBORIGIN_INCLUDE_DIR}'
+    substituteInPlace tests/import_export/Project/CMakeLists.txt \
+      --replace-fail \
+        ' ''${LIBORIGIN_INCLUDE_DIR} "''${CMAKE_SOURCE_DIR}/src/3rdparty/liborigin"' \
+        ' ''${LIBORIGIN_INCLUDE_DIR}'
+    # Upstream typo: missing -D prefix causes compiler failure when ENABLE_FITS=OFF
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_definitions(-FITS_DISABLED)' 'add_definitions(-DFITS_DISABLED)'
+    # Upstream bug: ROOTFilterTest is gated only on ZLIB+LZ4, failing when ENABLE_MCAP=ON pulls in LZ4 with ENABLE_ROOT=OFF
+    substituteInPlace tests/import_export/CMakeLists.txt \
+      --replace-fail \
+        'if(ZLIB_FOUND AND LZ4_FOUND AND ENABLE_TEST_IMPORTEXPORT_ROOT)' \
+        'if(ENABLE_ROOT AND ZLIB_FOUND AND LZ4_FOUND AND ENABLE_TEST_IMPORTEXPORT_ROOT)'
+    # Cantor::cantorlibs references Qt6::Svg in its link interface without calling find_dependency(Qt6Svg)
+    substituteInPlace cmake/FindCantor.cmake \
+      --replace-fail \
+        'if(Cantor_FOUND)' \
+        $'if(Cantor_FOUND)\n    find_package(Qt6Svg NO_MODULE REQUIRED)'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     cmake
@@ -44,45 +140,147 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.extra-cmake-modules
     shared-mime-info
     bison
-    flex
-    qt6.wrapQtAppsHook
+    kdePackages.wrapQtAppsHook
+  ]
+  ++ lib.optionals withPythonScripting [
+    python3Packages.shiboken6-generator
+    (python3.withPackages (p: [
+      p.pyside6
+      p.shiboken6
+    ]))
+  ];
+
+  buildInputs =
+    with kdePackages;
+    [
+      qtbase
+      karchive
+      kcompletion
+      kconfig
+      kcoreaddons
+      kcrash
+      ki18n
+      kiconthemes
+      kio
+      ktextwidgets
+      kxmlgui
+      kdoctools
+      kuserfeedback
+      purpose
+      syntax-highlighting
+      poppler
+      ktexteditor
+      kwidgetsaddons
+    ]
+    ++ [
+      gsl
+      zlib
+    ]
+    ++ lib.optionals withLiborigin [ liborigin ]
+    ++ lib.optionals withCantor [
+      kdePackages.cantor
+      kdePackages.kparts
+      kdePackages.kservice
+      kdePackages.qtsvg # referenced by Cantor::cantorlibs link interface
+    ]
+    ++ lib.optionals withFftw [ fftw ]
+    ++ lib.optionals withHdf5 [ hdf5 ]
+    ++ lib.optionals withNetcdf [ netcdf ]
+    ++ lib.optionals withMqtt [ kdePackages.qtmqtt ]
+    ++ lib.optionals withQtSerialPort [ kdePackages.qtserialport ]
+    ++ lib.optionals withQtSvg [ kdePackages.qtsvg ]
+    ++ lib.optionals withFits [ cfitsio ]
+    ++ lib.optionals withLibcerf [ libcerf ]
+    ++ lib.optionals withMcap [
+      zstd
+      lz4
+    ]
+    ++ lib.optionals withRoot [ lz4 ]
+    ++ lib.optionals withReadstat [ readstat ]
+    ++ lib.optionals withXlsx [ kdePackages.qxlsx ]
+    ++ lib.optionals withMatio [ matio ]
+    ++ lib.optionals withDiscount [ discount ]
+    ++ lib.optionals withOrcus [
+      liborcus
+      libixion
+      boost # needed for libixion headers
+    ]
+    ++ lib.optionals withEigen [ eigen ]
+    ++ lib.optionals withVectorBlf [
+      dbc-parser-cpp
+      vector-blf
+    ]
+    ++ lib.optionals withParquet [ arrow-cpp ]
+    ++ lib.optionals withPythonScripting [
+      python3
+      python3Packages.pyside6
+      python3Packages.shiboken6
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "QT_FIND_PRIVATE_MODULES" true)
+    (lib.cmakeBool "ENABLE_REPRODUCIBLE" true)
+    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "ENABLE_LIBORIGIN" withLiborigin)
+    (lib.cmakeBool "ENABLE_CANTOR" withCantor)
+    (lib.cmakeBool "ENABLE_FFTW" withFftw)
+    (lib.cmakeBool "ENABLE_HDF5" withHdf5)
+    (lib.cmakeBool "ENABLE_NETCDF" withNetcdf)
+    (lib.cmakeBool "ENABLE_MQTT" withMqtt)
+    (lib.cmakeBool "ENABLE_QTSERIALPORT" withQtSerialPort)
+    (lib.cmakeBool "ENABLE_QTSVG" withQtSvg)
+    (lib.cmakeBool "ENABLE_FITS" withFits)
+    (lib.cmakeBool "ENABLE_LIBCERF" withLibcerf)
+    (lib.cmakeBool "ENABLE_MCAP" withMcap)
+    (lib.cmakeBool "ENABLE_ROOT" withRoot)
+    (lib.cmakeBool "ENABLE_READSTAT" withReadstat)
+    (lib.cmakeBool "ENABLE_XLSX" withXlsx)
+    (lib.cmakeBool "ENABLE_MATIO" withMatio)
+    (lib.cmakeBool "ENABLE_DISCOUNT" withDiscount)
+    (lib.cmakeBool "ENABLE_ORCUS" withOrcus)
+    (lib.cmakeBool "ENABLE_EIGEN3" withEigen)
+    (lib.cmakeBool "ENABLE_PARQUET" withParquet)
+    (lib.cmakeBool "ENABLE_VECTOR_BLF" withVectorBlf)
+    (lib.cmakeBool "ENABLE_PYTHON_SCRIPTING" withPythonScripting)
+    (lib.cmakeBool "ENABLE_PYTHON_SDK" false)
+    (lib.cmakeBool "LOCAL_DBC_PARSER" false)
+    (lib.cmakeBool "LOCAL_VECTOR_BLF" false)
+  ]
+  ++ lib.optionals withPythonScripting [
+    (lib.cmakeFeature "PySide6_INCLUDE_DIRS" "${python3Packages.pyside6}/include/PySide6")
+    (lib.cmakeFeature "PySide6_TYPESYSTEMS" "${python3Packages.pyside6}/share/PySide6/typesystems")
+    (lib.cmakeFeature "Shiboken6_INCLUDE_DIRS" "${python3Packages.shiboken6}/include/shiboken6")
   ];
 
-  buildInputs = [
-    qt6.qtbase
-
-    kdePackages.karchive
-    kdePackages.kcompletion
-    kdePackages.kconfig
-    kdePackages.kcoreaddons
-    kdePackages.kcrash
-    kdePackages.kdoctools
-    kdePackages.ki18n
-    kdePackages.kiconthemes
-    kdePackages.kio
-    kdePackages.knewstuff
-    kdePackages.kparts
-    kdePackages.ktextwidgets
-    kdePackages.kxmlgui
-
-    kdePackages.syntax-highlighting
-    gsl
-
-    kdePackages.poppler
-    fftw
-    hdf5
-    netcdf
-    cfitsio
-    libcerf
-    kdePackages.cantor
-    zlib
-    lz4
-    readstat
-    matio
-    qt6.qtserialport
-    discount
+  qtWrapperArgs = lib.optionals withPythonScripting [
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    (python3Packages.makePythonPath [
+      python3Packages.pyside6
+      python3Packages.shiboken6
+    ])
   ];
 
+  nativeCheckInputs = [
+    glibcLocales
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals withQtSerialPort [ which ]
+  ++ lib.optionals withParquet [ tzdata ];
+
+  preCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+    export TZ=UTC
+  ''
+  + lib.optionalString withParquet ''
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
   meta = {
     description = "Free, open source and cross-platform data visualization and analysis software accessible to everyone";
     homepage = "https://labplot.kde.org";
@@ -99,7 +297,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     teams = [ lib.teams.ngi ];
-    mainProgram = "labplot2";
+    mainProgram = "labplot";
     platforms = lib.platforms.unix;
   };
 })
