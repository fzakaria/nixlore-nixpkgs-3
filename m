From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] conduit: parameterize mpi and add python/fortran support
Date: Thu, 31 Dec 2026 01:46:25 +0000
Message-ID: <609675.patch.8e97165286f5@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/8e97165286f58312a7326bd7f0314413ba6ddffc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014625.2uL-gVXqfjs-AErf-MS5zU45iYjopw7gKnvXniMRzlg@z>

---
 .../co/conduit/no-pip-python-modules.patch    | 58 ++++++++++++++
 pkgs/by-name/co/conduit/package.nix           | 77 +++++++++++++++++--
 2 files changed, 128 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/co/conduit/no-pip-python-modules.patch

diff --git a/pkgs/by-name/co/conduit/no-pip-python-modules.patch b/pkgs/by-name/co/conduit/no-pip-python-modules.patch
new file mode 100644
index 000000000000..85b2c5cee88a
--- /dev/null
+++ b/pkgs/by-name/co/conduit/no-pip-python-modules.patch
@@ -0,0 +1,58 @@
+diff --git a/src/libs/conduit/python/CMakeLists.txt b/src/libs/conduit/python/CMakeLists.txt
+index 55f35a1..9b9cbf5 100644
+--- a/src/libs/conduit/python/CMakeLists.txt
++++ b/src/libs/conduit/python/CMakeLists.txt
+@@ -38,15 +38,44 @@ SET(conduit_py_cpp_sources     conduit_python.cpp)
+ # Make sure we have access to numpy
+ include_directories(${NUMPY_INCLUDE_DIRS})
+ 
+-# add conduit + conduit_python modules
+-PYTHON_ADD_HYBRID_MODULE(NAME          conduit_python
+-                         DEST_DIR      python-modules
+-                         PY_MODULE_DIR conduit
+-                         PY_SETUP_FILE pyproject.toml
+-                         PY_SOURCES    ${conduit_py_python_sources}
+-                         SOURCES       ${conduit_py_headers}
+-                                       ${conduit_py_cpp_sources}
+-                         FOLDER        libs/python)
++# Do not use BLT's PYTHON_ADD_HYBRID_MODULE which invokes pip to stage the
++# pure python sources. Instead, stage the pure python sources directly with
++# CMake and create an equivalent conduit_python_py_setup target that the
++# compiled modules depend on.
++set(conduit_python_py_setup_stamp
++    "${CMAKE_CURRENT_BINARY_DIR}/conduit_python_py_setup.stamp")
++
++add_custom_command(OUTPUT ${conduit_python_py_setup_stamp}
++                   COMMAND ${CMAKE_COMMAND} -E make_directory
++                           "${PROJECT_BINARY_DIR}/python-modules/conduit"
++                   COMMAND ${CMAKE_COMMAND} -E copy_directory
++                           "${CMAKE_CURRENT_SOURCE_DIR}/py_src"
++                           "${PROJECT_BINARY_DIR}/python-modules/conduit"
++                   COMMAND ${CMAKE_COMMAND} -E touch
++                           ${conduit_python_py_setup_stamp}
++                   DEPENDS ${conduit_py_python_sources}
++                   VERBATIM)
++
++add_library(conduit_python_py_setup INTERFACE ${conduit_python_py_setup_stamp})
++set_property(TARGET conduit_python_py_setup APPEND PROPERTY
++             INTERFACE_LINK_DEPENDS ${conduit_python_py_setup_stamp})
++
++# install the staged pure python sources
++if(PYTHON_MODULE_INSTALL_PREFIX)
++    install(DIRECTORY "${PROJECT_BINARY_DIR}/python-modules/conduit"
++            DESTINATION "${PYTHON_MODULE_INSTALL_PREFIX}")
++else()
++    install(DIRECTORY "${PROJECT_BINARY_DIR}/python-modules/conduit"
++            DESTINATION python-modules)
++endif()
++
++# add the compiled conduit_python module
++PYTHON_ADD_COMPILED_MODULE(NAME          conduit_python
++                           DEST_DIR      python-modules
++                           PY_MODULE_DIR conduit
++                           SOURCES       ${conduit_py_headers}
++                                         ${conduit_py_cpp_sources}
++                           FOLDER        libs/python)
+ 
+ # link with the proper libs (beyond python)
+ target_link_libraries(conduit_python PRIVATE conduit)
diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
index 527a438dbc59..b701aa5cf208 100644
--- a/pkgs/by-name/co/conduit/package.nix
+++ b/pkgs/by-name/co/conduit/package.nix
@@ -3,7 +3,10 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  openmpi,
+  ninja,
+  gfortran,
+  mpi,
+  mpiCheckPhaseHook,
 
   # passthru
   conduit,
@@ -11,6 +14,8 @@
   nix-update-script,
 
   mpiSupport ? false,
+  pythonSupport ? false,
+  fortranSupport ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,28 +33,84 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2qzrkbYatHM47zu6834y2c/dL5E7K9h1EO1cs+Qx3bQ=";
   };
 
+  patches = lib.optionals pythonSupport [
+    ./no-pip-python-modules.patch
+  ];
+
   nativeBuildInputs = [
     cmake
+    ninja
+  ]
+  ++ lib.optionals mpiSupport [
+    mpi
+  ]
+  ++ lib.optionals fortranSupport [
+    gfortran
+  ]
+  ++ lib.optionals pythonSupport [
+    python3Packages.python
+    python3Packages.numpy
+    python3Packages.setuptools
+    python3Packages.pythonImportsCheckHook
   ];
 
   cmakeDir = "../src";
 
-  buildInputs = lib.optionals mpiSupport [
-    openmpi
+  buildInputs = lib.optionals pythonSupport [
+    python3Packages.python
+    python3Packages.numpy
   ];
 
+  propagatedBuildInputs =
+    lib.optionals mpiSupport [
+      mpi
+    ]
+    ++ lib.optionals pythonSupport [
+      (python3Packages.mkPythonMetaPackage {
+        inherit (finalAttrs) pname version meta;
+        dependencies = [
+          python3Packages.numpy
+        ]
+        ++ lib.optional mpiSupport (python3Packages.mpi4py.override { inherit mpi; });
+      })
+    ];
+
   cmakeFlags = [
     # Don't leak kernel version into the build output for reproducibility
     (lib.cmakeFeature "CMAKE_SYSTEM_VERSION" "")
     (lib.cmakeBool "ENABLE_MPI" mpiSupport)
+    (lib.cmakeBool "ENABLE_PYTHON" pythonSupport)
+    (lib.cmakeBool "ENABLE_FORTRAN" fortranSupport)
+  ]
+  ++ lib.optionals pythonSupport [
+    (lib.cmakeFeature "PYTHON_MODULE_INSTALL_PREFIX" "${placeholder "out"}/${python3Packages.python.sitePackages}")
   ];
 
+  nativeInstallCheckInputs =
+    lib.optionals mpiSupport [
+      mpiCheckPhaseHook
+    ]
+    ++ lib.optionals (pythonSupport && mpiSupport) [
+      (python3Packages.mpi4py.override { inherit mpi; })
+    ];
+
+  pythonImportsCheck = [ "conduit" ];
+
   installCheckPhase =
     let
-      excludedTests = lib.optionals stdenv.hostPlatform.isDarwin [
-        # SIGTRAP***Exception
-        "t_conduit_fixed_size_vector"
-      ];
+      excludedTests =
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          # SIGTRAP***Exception
+          "t_conduit_fixed_size_vector"
+        ]
+        ++ lib.optionals fortranSupport [
+          # Non-target array aliased via C pointer fails under gfortran 16 optimization
+          "t_f_conduit_node_int"
+        ]
+        ++ lib.optionals mpiSupport [
+          # conduit_blueprint_mpi_mesh_utils.topdown_17_domain fails with MPI_ERR_TRUNCATE under OpenMPI 5
+          "t_blueprint_mpi_mesh_tiled"
+        ];
 
       excludedTestsString = lib.optionalString (
         excludedTests != [ ]
@@ -67,6 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       withMpi = conduit.override { mpiSupport = true; };
+      withPython = conduit.override { pythonSupport = true; };
+      withFortran = conduit.override { fortranSupport = true; };
       pythonModule = python3Packages.conduit;
       pythonModuleWithMpi = python3Packages.conduit-mpi;
     };
