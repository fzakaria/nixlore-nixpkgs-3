From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.cadquery-ocp: init at 7.9.3.1.1
Date: Sun, 01 Feb 2026 22:45:37 +0000
Message-ID: <486070.patch.13f3eb535dd8@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/13f3eb535dd816ca534bf9d55acd17a702f23339
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cadquery-ocp/default.nix   | 170 ++++++++++++++++++
 .../cadquery-ocp/ocp-cmake.patch              |  42 +++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 214 insertions(+)
 create mode 100644 pkgs/development/python-modules/cadquery-ocp/default.nix
 create mode 100644 pkgs/development/python-modules/cadquery-ocp/ocp-cmake.patch

diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
new file mode 100644
index 000000000000..493a383021f9
--- /dev/null
+++ b/pkgs/development/python-modules/cadquery-ocp/default.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  buildPythonPackage,
+  stdenv,
+  fetchFromGitHub,
+  isPy3k,
+  python,
+  llvmPackages_20,
+
+  # build
+  cmake,
+  mpi,
+  ninja,
+  pybind11,
+
+  # dependencies
+  fmt,
+  fontconfig,
+  freeglut,
+  libGL,
+  libGLU,
+  opencascade-occt,
+  rapidjson,
+  vtk,
+}:
+let
+  llvm = llvmPackages_20.llvm;
+  clang = llvmPackages_20.clang;
+  inherit (llvmPackages_20) libclang;
+
+  pythonEnv = python.withPackages (
+    ps:
+    with ps;
+    [
+      click
+      jinja2
+      joblib
+      logzero
+      lief
+      pandas
+      path
+      pybind11
+      pyparsing
+      schema
+      toml
+      toposort
+      tqdm
+    ]
+    ++ [ (ps.clang.override { llvmPackages = llvmPackages_20; }) ]
+  );
+
+  version = "7.9.3.1.1";
+
+  ocp-src = fetchFromGitHub {
+    owner = "CadQuery";
+    repo = "OCP";
+    rev = version;
+    hash = "sha256-TKvJ03WHVuUAMTHLr2KWjKU1rBoSOfpAIxjjpYKN2nQ=";
+    fetchSubmodules = true;
+  };
+
+  ocp-stubs = stdenv.mkDerivation {
+    pname = "cadquery-ocp-stubs";
+    inherit version;
+    src = ocp-src;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+      clang
+      pythonEnv
+    ];
+
+    buildInputs = [
+      fontconfig
+      freeglut
+      libGL
+      libGLU
+      llvm
+      clang
+      libclang
+      (opencascade-occt.override { withVtk = true; })
+      rapidjson
+      vtk
+    ];
+
+    patches = [ ./ocp-cmake.patch ];
+
+    postPatch = ''
+      sed -i 's|-Wno-deprecated-declarations|-Wno-deprecated-declarations",\n        "-Wno-invalid-constexpr|' pywrap/bindgen/translation_unit.py
+    '';
+
+    dontFixup = true;
+
+    configurePhase = ''
+      CLANG_RESOURCE_DIR=$(${clang}/bin/clang -print-resource-dir)
+      cmake -G Ninja -S . -B build_dir \
+        -DN_PROC=$NIX_BUILD_CORES \
+        -DCLANG_INC_DIR="$CLANG_RESOURCE_DIR/include" \
+        -DPython_ROOT_DIR="${pythonEnv}"
+    '';
+
+    buildPhase = ''
+      cmake --build build_dir --target pywrap
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      cp -r build_dir/OCP/* $out/
+    '';
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "cadquery-ocp";
+  inherit version;
+  pyproject = false;
+  disabled = !isPy3k;
+
+  src = ocp-stubs;
+
+  dontUnpack = true;
+
+  postPatch = ''
+    cp -r $src/* .
+    chmod -R u+w .
+    sed -i '/WrappingPythonCore/d' CMakeLists.txt
+    sed -i "/Python::Module/a\  ${fmt}/lib/libfmt.so" CMakeLists.txt
+    VTK_WRAP=$(echo ${vtk}/lib/libvtkWrappingPythonCore*.so)
+    sed -i "/Python::Module/a\  $VTK_WRAP" CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    clang
+    cmake
+    llvm
+    mpi
+    ninja
+    pybind11
+  ];
+
+  buildInputs = [
+    fmt
+    fontconfig
+    freeglut
+    libGL
+    libGLU
+    (opencascade-occt.override { withVtk = true; })
+    rapidjson
+    vtk
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D *.so -t $out/${python.sitePackages}
+
+    runHook postInstall
+  '';
+
+  pythonImportsCheck = [ "OCP" ];
+
+  meta = {
+    description = "Python wrapper for OpenCASCADE generated using pywrap (CadQuery OCP)";
+    homepage = "https://github.com/CadQuery/OCP";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/development/python-modules/cadquery-ocp/ocp-cmake.patch b/pkgs/development/python-modules/cadquery-ocp/ocp-cmake.patch
new file mode 100644
index 000000000000..92cab8995bdc
--- /dev/null
+++ b/pkgs/development/python-modules/cadquery-ocp/ocp-cmake.patch
@@ -0,0 +1,42 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -11,7 +11,6 @@
+ find_package( VTK REQUIRED
+   COMPONENTS
+     CommonCore
+-    WrappingPythonCore
+     RenderingCore
+     RenderingOpenGL2
+     CommonDataModel
+@@ -106,6 +105,17 @@
+ 
+ set(ENV{PYTHONPATH} ${CMAKE_SOURCE_DIR}/pywrap )
+ 
++
++foreach(inc IN LISTS OPENGL_INCLUDE_DIRS)
++  list(APPEND G_inc_dirs -i ${inc}/)
++endforeach()
++foreach(inc IN LISTS CXX_INCLUDES)
++  list(APPEND G_inc_dirs ${inc})
++endforeach()
++foreach(inc IN LISTS RapidJSON_INCLUDE_DIRS)
++  list(APPEND G_inc_dirs -i ${inc}/)
++endforeach()
++set(CLANG_BUILTIN_DIR "${CLANG_INC_DIR}" CACHE PATH "Path to clang builtin headers")
+ add_custom_command(
+     OUTPUT ${CMAKE_BINARY_DIR}/OCP/CMakeLists.txt
+     COMMAND
+@@ -115,11 +125,9 @@
+         -n ${N_PROC}
+         -l ${LIBCLANG_PATH}
+         -i ${VTK_INCLUDE_DIR}/
+-        -i ${OPENGL_INCLUDE_DIRS}
+-        -i ${RapidJSON_INCLUDE_DIRS}
+-        -i ${CLANG_INSTALL_PREFIX}/lib/clang/${LLVM_VERSION_MAJOR}/include/
++        ${G_inc_dirs}
++        -i ${CLANG_INC_DIR}/
+         -p ${CMAKE_SOURCE_DIR}
+-        ${CXX_INCLUDES}
+         all ${CMAKE_SOURCE_DIR}/ocp.toml ${PLATFORM}
+         WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
+     DEPENDS ${CMAKE_SOURCE_DIR}/ocp.toml
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fa47a8a2eea..20ce6c3eec73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2894,6 +2894,8 @@ self: super: with self; {
 
   cachy = callPackage ../development/python-modules/cachy { };
 
+  cadquery-ocp = callPackage ../development/python-modules/cadquery-ocp { };
+
   cadwyn = callPackage ../development/python-modules/cadwyn { };
 
   caffe = toPythonModule (
