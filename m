From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.minitcl: init at 9.1.0
Date: Wed, 30 Dec 2026 13:33:01 +0000
Message-ID: <609431.patch.ae7420694784@nixpkgs.nixlore.dev>
In-Reply-To: <609431@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431/commits/ae74206947844e4b25f56356ae0ec8d2fd11ff49
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6, claude-sonnet-5-6)
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 .../python-modules/minitcl/default.nix        | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/minitcl/default.nix

diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
new file mode 100644
index 000000000000..b5bb5624c21a
--- /dev/null
+++ b/pkgs/development/python-modules/minitcl/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pybind11,
+  pybind11-stubgen,
+  pytestCheckHook,
+  setuptools,
+  zlib,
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
+    fetchSubmodules = true;
+    hash = "sha256-UmXhf6yVVFoxhMON1ni0AThLSUGJQUxSpGQ5b4fe6Ho=";
+  };
+
+  build-system = [
+    pybind11
+    pybind11-stubgen
+    setuptools
+  ];
+
+  buildInputs = [ zlib ];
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
+    license = with lib.licenses; [
+      mit
+      tcltk
+    ];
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
