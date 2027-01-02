From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.minitcl: init at 9.1.0
Date: Sat, 02 Jan 2027 14:10:32 +0000
Message-ID: <610635.patch.900295206b52@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/900295206b52650d9f251c0cc6a99dc6528e040a
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6, claude-sonnet-5-6)
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 .../python-modules/minitcl/default.nix        | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/minitcl/default.nix

diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
new file mode 100644
index 000000000000..8400f30d93be
--- /dev/null
+++ b/pkgs/development/python-modules/minitcl/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  tcl-9_1,
+
+  # build-system
+  pybind11,
+  pybind11-stubgen,
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "minitcl";
+  version = "9.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "librelane";
+    repo = "minitcl-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xWGzrN5k3pfUKC8nOaMCwWFU9Iu/bqSVemiB0b6RaLg=";
+  };
+
+  # use nixpkgs' Tcl instead of the tcl submodule
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        '__file_dir__ / "tcl" / "generic" / "tcl.h"' \
+        'Path("${lib.getDev tcl-9_1}/include/tcl.h")' \
+      --replace-fail \
+        'include_dirs=[tcl / "generic"],' \
+        'include_dirs=["${lib.getDev tcl-9_1}/include"],' \
+      --replace-fail \
+        'extra_objects=[str(tcl / "libtcl9.1.a")],' \
+        "" \
+      --replace-fail \
+        'libraries=["z"]' \
+        'libraries=["${tcl-9_1.libPrefix}"]' \
+      --replace-fail \
+        '"build_ext": build_minitcl' \
+        '"build_ext": build_ext'
+  '';
+
+  build-system = [
+    pybind11
+    pybind11-stubgen
+    setuptools
+  ];
+
+  buildInputs = [ tcl-9_1 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # test the installed module, which has the compiled extension
+  preCheck = ''
+    rm -r minitcl
+  '';
+
+  pythonImportsCheck = [ "minitcl" ];
+
+  meta = {
+    description = "Minimal Python bindings to the Tcl interpreter";
+    homepage = "https://github.com/librelane/minitcl-python";
+    changelog = "https://github.com/librelane/minitcl-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gonsolo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..668a31dc1961 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11208,6 +11208,8 @@ self: super: with self; {
 
   minisbd = callPackage ../development/python-modules/minisbd { };
 
+  minitcl = callPackage ../development/python-modules/minitcl { };
+
   miniupnpc = callPackage ../development/python-modules/miniupnpc { };
 
   mintotp = callPackage ../development/python-modules/mintotp { };
