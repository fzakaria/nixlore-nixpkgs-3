From: "flouffy0" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.tetgen: init at 0.8.4
Date: Wed, 02 Dec 2026 21:10:14 +0000
Message-ID: <596808.patch.16b708633e22@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/16b708633e22243e0aa9be42e0afa6cd7d6d45ea
X-GitHub-Login: flouffy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211014.FpYvgvjvroLHFb3D6Tb2i9h0jjer9qX0oi0KYzz7zPY@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/tetgen/default.nix         | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/tetgen/default.nix

diff --git a/pkgs/development/python-modules/tetgen/default.nix b/pkgs/development/python-modules/tetgen/default.nix
new file mode 100644
index 000000000000..3186d31c4541
--- /dev/null
+++ b/pkgs/development/python-modules/tetgen/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  scikit-build-core,
+  nanobind,
+
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  autoPatchelfHook,
+
+  # buildInputs
+  python,
+  numpy,
+
+  # tests
+  pytestCheckHook,
+  meshio,
+  pyvista,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tetgen";
+  version = "0.8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyvista";
+    repo = "tetgen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oBr1OtA6dlT5UFmyQjBVt8XwXDz23x/o/O5FlkD7HMI=";
+  };
+
+  build-system = [
+    scikit-build-core
+    nanobind
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    python
+    numpy
+  ];
+
+  # CMakeLists.txt imports nanobind with find_package(nanobind CONFIG), which
+  # does not look at site-packages on its own. The nanobind Python package
+  # ships its CMake config under site-packages/nanobind/cmake.
+  preConfigure = ''
+    export nanobind_DIR="${nanobind}/lib/${python.libPrefix}/site-packages/nanobind/cmake"
+  '';
+
+  # scikit-build-core drives CMake itself.
+  dontUseCmakeConfigure = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    meshio
+    pyvista
+  ];
+
+  # test_mesh_repair requires pymeshfix, which is not packaged in nixpkgs.
+  disabledTests = [ "test_mesh_repair" ];
+
+  pythonImportsCheck = [ "tetgen" ];
+
+  meta = {
+    description = "Python interface to the TetGen tetrahedral mesh generator";
+    homepage = "https://github.com/pyvista/tetgen";
+    # The bindings are MIT, the bundled TetGen C++ sources are AGPL-3.0-or-later.
+    license = [
+      lib.licenses.mit
+      lib.licenses.agpl3Plus
+    ];
+    maintainers = [ lib.maintainers.flouffy0 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b766cd552ab..4b73b41822c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21164,6 +21164,8 @@ self: super: with self; {
 
   testtools = callPackage ../development/python-modules/testtools { };
 
+  tetgen = callPackage ../development/python-modules/tetgen { };
+
   texsoup = callPackage ../development/python-modules/texsoup { };
 
   text-unidecode = callPackage ../development/python-modules/text-unidecode { };
