From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.genesis-world: init at 1.4.7
Date: Wed, 02 Dec 2026 21:10:19 +0000
Message-ID: <596808.patch.ed1050d01858@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/ed1050d018584d0c8176ec0667f15ef1a40c73c1
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211019.aFCCziRn0Ycuis8BO3r-ZlfMEEzQk7JMmBztXf13Tak@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/genesis-world/default.nix  | 172 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 174 insertions(+)
 create mode 100644 pkgs/development/python-modules/genesis-world/default.nix

diff --git a/pkgs/development/python-modules/genesis-world/default.nix b/pkgs/development/python-modules/genesis-world/default.nix
new file mode 100644
index 000000000000..77673a1822bc
--- /dev/null
+++ b/pkgs/development/python-modules/genesis-world/default.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  runCommand,
+
+  # build-system
+  setuptools,
+  wheel,
+  cython,
+  numpy,
+
+  # dependencies
+  psutil,
+  quadrants,
+  pydantic,
+  frozendict,
+  trimesh,
+  xacro,
+  libigl,
+  py-cpuinfo,
+  mujoco,
+  moviepy,
+  av,
+  zstandard,
+  pyglet,
+  freetype-py,
+  pyopengl,
+  numba,
+  pymeshlab,
+  pycollada,
+  pygltflib,
+  dracopy,
+  tetgen,
+  pygel3d,
+  pillow,
+  opencv-python,
+  scikit-image,
+  coacd,
+  rtree,
+  openexr,
+  fast-simplification,
+  pysplashsurf,
+  torch,
+
+  # passthru tests
+  python,
+  pythonOlder,
+  pythonAtLeast,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "genesis-world";
+  version = "1.4.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Genesis-Embodied-AI";
+    repo = "genesis-world";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/aJBZpBow+avGqCt2s2kZAbwpzL8gfuzjbRBDMmfdSg=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+    cython
+    numpy
+  ];
+
+  dependencies = [
+    psutil
+    quadrants
+    pydantic
+    numpy
+    frozendict
+    trimesh
+    xacro
+    libigl
+    py-cpuinfo
+    mujoco
+    moviepy
+    av
+    zstandard
+    pyglet
+    freetype-py
+    pyopengl
+    numba
+    pymeshlab
+    pycollada
+    pygltflib
+    dracopy
+    tetgen
+    pygel3d
+    pillow
+    opencv-python
+    scikit-image
+    coacd
+    rtree
+    openexr
+    fast-simplification
+    pysplashsurf
+    # Imported unconditionally by genesis/__init__.py; upstream asks the user
+    # to install PyTorch first (README "Quick Installation"), so it is not in
+    # pyproject.toml, but it is a hard runtime requirement.
+    torch
+  ];
+
+  postPatch = ''
+    # gs-madrona is an optional batch renderer imported under try/except.
+    # Packaging it would require two proprietary NVIDIA CUDA wheels
+    # (nvidia-cuda-nvrtc-cu12, nvidia-nvjitlink-cu12).
+    sed -i '/gs-madrona/d' pyproject.toml
+  '';
+
+  # The upstream suite requires a GPU backend (tests/gpu_info.py) and downloads
+  # scene assets at test time; neither works in the Nix sandbox.
+  doCheck = false;
+
+  # numba's cache=True decorators write compiled kernels next to the sources;
+  # point them at a writable directory so the import check never touches $out.
+  env.NUMBA_CACHE_DIR = "/build/numba-cache";
+
+  # pymeshlab installs everything under site-packages/pymeshlab and ships no
+  # top-level .dist-info, so pythonRuntimeDepsCheck cannot resolve it even
+  # though it is importable.
+  dontCheckRuntimeDeps = true;
+
+  # upstream declares requires-python ">=3.12,<3.15", and quadrants has no
+  # wheel past cp314.
+  disabled = pythonOlder "3.12" || pythonAtLeast "3.15";
+
+  pythonImportsCheck = [ "genesis" ];
+
+  passthru.tests.import =
+    runCommand "genesis-world-import"
+      {
+        nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+      }
+      ''
+        # numba's cache=True decorators need a writable cache directory; the
+        # Nix store is read-only.
+        export NUMBA_CACHE_DIR=$(mktemp -d)
+        python -c "import genesis as gs; print(gs.__version__)" > $out
+        grep -qF "${finalAttrs.version}" $out
+      '';
+
+  passthru.tests.init =
+    runCommand "genesis-world-init-cpu"
+      {
+        nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+      }
+      ''
+        # numba's cache=True decorators need a writable cache directory; the
+        # Nix store is read-only.
+        export NUMBA_CACHE_DIR=$(mktemp -d)
+        python -c "import genesis as gs; gs.init(backend=gs.cpu, logging_level='warning'); print(gs.__version__)" > $out
+        grep -qF "${finalAttrs.version}" $out
+      '';
+
+  meta = {
+    description = "Universal and generative physics engine";
+    homepage = "https://github.com/Genesis-Embodied-AI/genesis-world";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.fluffy-den ];
+    mainProgram = "gs";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9be2bf62852..a49be27af103 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6834,6 +6834,8 @@ self: super: with self; {
 
   generic = callPackage ../development/python-modules/generic { };
 
+  genesis-world = callPackage ../development/python-modules/genesis-world { };
+
   genie-partner-sdk = callPackage ../development/python-modules/genie-partner-sdk { };
 
   geniushub-client = callPackage ../development/python-modules/geniushub-client { };
