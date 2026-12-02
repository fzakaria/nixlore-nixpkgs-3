From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.libigl: init at 2.6.3
Date: Wed, 02 Dec 2026 21:10:17 +0000
Message-ID: <596808.patch.fade9842bf85@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/fade9842bf85b23da9013bc8d43d9ad25d043c85
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211017.mtrSvl8lHVORZlchc0OlJN8JNoKOTadX-lEhJlRujBE@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/libigl/default.nix         | 128 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/development/python-modules/libigl/default.nix

diff --git a/pkgs/development/python-modules/libigl/default.nix b/pkgs/development/python-modules/libigl/default.nix
new file mode 100644
index 000000000000..fcc747ab2675
--- /dev/null
+++ b/pkgs/development/python-modules/libigl/default.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  nanobind,
+  packaging,
+  scikit-build-core,
+  typing-extensions,
+
+  # nativeBuildInputs
+  cmake,
+  ninja,
+
+  # buildInputs
+  cgal,
+  eigen,
+  embree,
+
+  # dependencies (also declared as pyproject build requirements)
+  numpy,
+  scipy,
+
+  # options
+  withCGAL ? false,
+  withEmbree ? false,
+  withTetgen ? false,
+  withTriangle ? false,
+}:
+
+let
+  # CMakeLists.txt pulls libigl in through FetchContent. The nixpkgs `libigl`
+  # package is headers-only: it installs no CMake package targets, so it cannot
+  # satisfy libigl's own CMakeLists. Pin the exact commit the 2.6.3 bindings are
+  # tested against instead and hand it over via FETCHCONTENT_SOURCE_DIR_LIBIGL.
+  libigl-src = fetchFromGitHub {
+    owner = "libigl";
+    repo = "libigl";
+    rev = "f68f01c23ac82351e2543ce8c529b6d4c89fdf16";
+    hash = "sha256-uef7aTF2U3iPVAWDGRIsH0YV0l/w8VxtYFPYVkuC1dI=";
+  };
+in
+
+buildPythonPackage {
+  pname = "libigl";
+  version = "2.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "libigl";
+    repo = "libigl-python-bindings";
+    tag = "2.6.3";
+    hash = "sha256-m/bHn7DFu2BIj0Pgd9+0t5JeY1kLlMTJsWvKMwZNVYU=";
+  };
+
+  # pyproject.toml declares all of these under [build-system].requires and
+  # pypa build verifies them against the installed build environment.
+  build-system = [
+    scikit-build-core
+    nanobind
+    numpy
+    scipy
+    packaging
+    typing-extensions
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = lib.optionals withCGAL [ cgal ] ++ lib.optionals withEmbree [ embree ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  # The CMake project fetches nanobind, eigen and libigl itself; point all three
+  # at the pinned sources and forbid any network access during configuration.
+  env = {
+    CMAKE_ARGS = lib.concatStringsSep " " (
+      [
+        "-DFETCHCONTENT_SOURCE_DIR_NANOBIND=${nanobind.src}"
+        "-DFETCHCONTENT_SOURCE_DIR_EIGEN=${eigen.src}"
+        "-DFETCHCONTENT_SOURCE_DIR_LIBIGL=${libigl-src}"
+        "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+        "-DCMAKE_POLICY_DEFAULT_CMP0169=OLD"
+
+        "-DLIBIGL_COPYLEFT_CORE=ON"
+        (lib.cmakeFeature "LIBIGL_COPYLEFT_CGAL" (lib.boolToString withCGAL))
+        (lib.cmakeFeature "LIBIGL_EMBREE" (lib.boolToString withEmbree))
+        (lib.cmakeFeature "LIBIGL_COPYLEFT_TETGEN" (lib.boolToString withTetgen))
+        (lib.cmakeFeature "LIBIGL_RESTRICTED_TRIANGLE" (lib.boolToString withTriangle))
+        "-DLIBIGL_SPECTRA=OFF"
+        "-DLIBIGL_PREDICATES=OFF"
+        "-DLIBIGL_CYCODEBASE=OFF"
+        "-DLIBIGL_RESTRICTED_MATLAB=OFF"
+        "-DLIBIGL_RESTRICTED_MOSEK=OFF"
+      ]
+      ++ lib.optionals withEmbree [
+        "-Dembree_DIR=${embree}/lib/cmake/embree-4"
+      ]
+    );
+  };
+
+  # scikit-build-core drives CMake itself.
+  dontUseCmakeConfigure = true;
+
+  preBuild = ''
+    export CMAKE_GENERATOR=Ninja
+  '';
+
+  # tests/test_all.py imports igl.triangle, igl.copyleft.cgal/tetgen,
+  # igl.embree, igl.spectra, igl.predicates and igl.cycodebase, all of which
+  # this build disables.
+  doCheck = false;
+
+  pythonImportsCheck = [ "igl" ];
+
+  meta = {
+    description = "Python bindings for the libigl geometry processing library";
+    homepage = "https://libigl.github.io/libigl-python-bindings/";
+    license = with lib.licenses; [ mpl20 ] ++ lib.optionals (withCGAL || withTetgen) [ gpl3Plus ];
+    maintainers = [ lib.maintainers.fluffy-den ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 086d42982327..5b43d4d5b4bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9797,6 +9797,8 @@ self: super: with self; {
 
   libgravatar = callPackage ../development/python-modules/libgravatar { };
 
+  libigl = callPackage ../development/python-modules/libigl { };
+
   libiio =
     (toPythonModule (
       pkgs.libiio.override {
