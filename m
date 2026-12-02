From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.pygel3d: init at 0.8.2
Date: Wed, 02 Dec 2026 21:10:16 +0000
Message-ID: <596808.patch.96d9ee9d3a98@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/96d9ee9d3a981726230e09cc6f1ba13fb29bf348
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211016.pR2kYMcWKQUmwifnvlo6Cyj6oXHhDF9BKaEPIzR2Lrg@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/pygel3d/default.nix        | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygel3d/default.nix

diff --git a/pkgs/development/python-modules/pygel3d/default.nix b/pkgs/development/python-modules/pygel3d/default.nix
new file mode 100644
index 000000000000..dba08c254e77
--- /dev/null
+++ b/pkgs/development/python-modules/pygel3d/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  cmake,
+  ninja,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
+  pythonRelaxDepsHook,
+
+  # dependencies
+  numpy,
+  plotly,
+  scipy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pygel3d";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "janba";
+    repo = "GEL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hr67YOqxWhosBeE/8xn5ytSQ6bvB/wmGAglpONzu9Vg=";
+  };
+
+  # setup.py hardcodes -DUse_GLGraphics=ON, which makes CMake FetchContent
+  # download and build GLFW at build time. The OpenGL viewer is only useful
+  # interactively, so build the headless library instead; with the option off
+  # CMakeLists.txt already excludes src/PyGEL/Viewer.cpp from the PyGEL target.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "-DUse_GLGraphics=ON" "-DUse_GLGraphics=OFF"
+  '';
+
+  build-system = [
+    setuptools
+    cmake
+    ninja
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = [
+    numpy
+    plotly
+    scipy
+  ];
+
+  # Upstream pins plotly <6; nixpkgs ships plotly 6 and the modules used here
+  # (plotly.graph_objects) still work with it.
+  pythonRelaxDeps = [ "plotly" ];
+
+  # setup.py configures and builds the CMake project itself.
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [
+    "pygel3d"
+    "pygel3d.hmesh"
+    "pygel3d.graph"
+    "pygel3d.jupyter_display"
+    "pygel3d.spatial"
+  ];
+
+  meta = {
+    description = "Python bindings for the GEL polygonal mesh processing library";
+    homepage = "https://github.com/janba/GEL";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.fluffy-den ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f30bc09a294..086d42982327 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15327,6 +15327,8 @@ self: super: with self; {
 
   pygdbmi = callPackage ../development/python-modules/pygdbmi { };
 
+  pygel3d = callPackage ../development/python-modules/pygel3d { };
+
   pygelf = callPackage ../development/python-modules/pygelf { };
 
   pygeocodio = callPackage ../development/python-modules/pygeocodio { };
