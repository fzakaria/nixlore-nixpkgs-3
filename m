From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fasm: init at 0.0.2-unstable-2023-10-09
Date: Fri, 20 Nov 2026 00:56:24 +0000
Message-ID: <590687.patch.2d79190ad6dc@nixpkgs.nixlore.dev>
In-Reply-To: <590687@nixpkgs.nixlore.dev>
References: <590687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590687/commits/2d79190ad6dc33f6af9ff4070613c73dc75966c2
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FPGA Assembly parser that prjxray's fasm2frames uses to turn
nextpnr-xilinx output into 7-series bitstream frames. The openXC7 fork,
with its ANTLR parser built against nixpkgs' antlr4_9.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 .../python-modules/fasm/default.nix           | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/fasm/default.nix

diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
new file mode 100644
index 000000000000..198b48b0ec63
--- /dev/null
+++ b/pkgs/development/python-modules/fasm/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  cmake,
+  jre_headless,
+  antlr4_9,
+  textx,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "fasm";
+  version = "0.0.2-unstable-2023-10-09";
+  pyproject = true;
+
+  # The openXC7 fork, which nextpnr-xilinx and prjxray use.
+  src = fetchFromGitHub {
+    owner = "openXC7";
+    repo = "fasm";
+    rev = "2f57ccb1727a120e8cacbb95c578f3c71bdcc95a";
+    fetchSubmodules = true;
+    hash = "sha256-4Na24czHPGvxuNuWKDiLkoBamsbqjGQkaQc8ogYHtuA=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "class CMakeExtension(Extension):" $'class CMakeExtension(Extension):\n    __hash__ = object.__hash__' \
+      --replace-fail "self.antlr_runtime = 'static'" "self.antlr_runtime = 'shared'"
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail '$'{CMAKE_CURRENT_SOURCE_DIR}/../third_party/antlr4_lib/antlr-4.9.3-complete.jar \
+        ${antlr4_9}/share/java/antlr-4.9.3-complete.jar
+    substituteInPlace third_party/googletest/googletest/src/gtest-death-test.cc \
+      --replace-fail "#include <utility>" $'#include <utility>\n#include <cstdint>'
+  '';
+
+  # setup.py runs CMake for the ANTLR parser itself.
+  dontUseCmakeConfigure = true;
+  env = {
+    CMAKE_POLICY_VERSION_MINIMUM = "3.5";
+    ANTLR4_RUNTIME_INCLUDE = "${lib.getDev antlr4_9.runtime.cpp}/include/antlr4-runtime";
+  };
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    jre_headless
+  ];
+
+  buildInputs = [ antlr4_9.runtime.cpp ];
+
+  dependencies = [ textx ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Test the installed package, which has the compiled parser.
+  preCheck = ''
+    rm -r fasm
+  '';
+
+  enabledTestPaths = [ "tests" ];
+
+  pythonImportsCheck = [
+    "fasm"
+    "fasm.parser.antlr"
+  ];
+
+  meta = {
+    description = "FPGA Assembly (FASM) parser and generator";
+    homepage = "https://github.com/openXC7/fasm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gonsolo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b183fdeee765..e9ffd3ff0652 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6070,6 +6070,8 @@ self: super: with self; {
 
   farama-notifications = callPackage ../development/python-modules/farama-notifications { };
 
+  fasm = callPackage ../development/python-modules/fasm { };
+
   fast-array-utils = callPackage ../development/python-modules/fast-array-utils { };
 
   fast-colorthief = callPackage ../development/python-modules/fast-colorthief { };
