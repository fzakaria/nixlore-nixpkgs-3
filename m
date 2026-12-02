From: "flouffy0" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.dracopy: init at 2.2.0
Date: Wed, 02 Dec 2026 21:10:15 +0000
Message-ID: <596808.patch.9148e43545f8@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/9148e43545f824ef4c0196f1b7f4dd85efe83b73
X-GitHub-Login: flouffy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211015.DTu8bv71TrNbFXLm2nOOuugXcrHyU9neS9FGpJK76PI@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/dracopy/default.nix        | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/dracopy/default.nix

diff --git a/pkgs/development/python-modules/dracopy/default.nix b/pkgs/development/python-modules/dracopy/default.nix
new file mode 100644
index 000000000000..d3cc459b1957
--- /dev/null
+++ b/pkgs/development/python-modules/dracopy/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  scikit-build,
+  wheel,
+
+  # nativeBuildInputs
+  cmake,
+  gnumake,
+  cython,
+  numpy,
+  autoPatchelfHook,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dracopy";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "seung-lab";
+    repo = "DracoPy";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-nrGEHbBJ7BQFzJPq/KfMCe/LsYN7KViqEbfubo5W6GE=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+    scikit-build
+    wheel
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gnumake
+    cython
+    numpy
+    autoPatchelfHook
+  ];
+
+  dependencies = [ numpy ];
+
+  # The mesh-building code passes a str literal where a Cython char* is
+  # expected, which fails to compile with Cython 3.
+  postPatch = ''
+    sed -i 's/push_back("")/push_back(b"")/g' src/DracoPy.pyx
+  '';
+
+  # setup.py drives scikit-build against ./draco itself; there is no top-level
+  # CMakeLists.txt for the CMake hook to configure.
+  dontUseCmakeConfigure = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+  ];
+
+  pythonImportsCheck = [ "DracoPy" ];
+
+  meta = {
+    description = "Python wrapper for the Draco mesh compression library";
+    homepage = "https://github.com/seung-lab/DracoPy";
+    license = lib.licenses.asl20;
+    mainProgram = "draco_encoder";
+    maintainers = [ lib.maintainers.flouffy0 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b73b41822c0..fbd6845ef633 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5336,6 +5336,8 @@ self: super: with self; {
 
   draccus = callPackage ../development/python-modules/draccus { };
 
+  dracopy = callPackage ../development/python-modules/dracopy { };
+
   drafthorse = callPackage ../development/python-modules/drafthorse { };
 
   draftjs-exporter = callPackage ../development/python-modules/draftjs-exporter { };
