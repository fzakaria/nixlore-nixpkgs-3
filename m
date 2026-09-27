From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pyobjc-framework-SystemConfiguration: init at 13.1
Date: Sun, 27 Sep 2026 18:36:01 +0000
Message-ID: <567590.patch.574d3706e167@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/574d3706e1679d828730cd258be601a3d32eaf86
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927183601.qU3VqKICM60pTqJ7F1MlN5kWVoMFKkAJG-TfAOKM0aM@z>

---
 .../default.nix                               | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix b/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix
new file mode 100644
index 000000000000..b41ca96c9fa2
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  darwin,
+  lib,
+  pyobjc-core,
+  pyobjc-framework-Cocoa,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyobjc-framework-SystemConfiguration";
+  pyproject = true;
+
+  inherit (pyobjc-core) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/pyobjc-framework-SystemConfiguration";
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ darwin.libffi ];
+
+  nativeBuildInputs = [ darwin.DarwinTools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  patches = [ ../pyobjc-core/use-PATH-for-macOS-tools.patch ];
+
+  preCheck = ''
+    rm PyObjCTest/test_scdynamicstorecopydhcpinfo.py
+  '';
+
+  dependencies = [
+    pyobjc-core
+    pyobjc-framework-Cocoa
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-I${lib.getDev darwin.libffi}/include"
+    "-Wno-error=unused-command-line-argument"
+  ];
+
+  pythonImportsCheck = [ "SystemConfiguration" ];
+
+  meta = {
+    description = "PyObjC wrappers for the SystemConfiguration framework on macOS";
+    homepage = "https://github.com/ronaldoussoren/pyobjc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f52dc4f5984..353a4b5d299e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16156,6 +16156,10 @@ self: super: with self; {
 
   pyobjc-framework-Security = callPackage ../development/python-modules/pyobjc-framework-Security { };
 
+  pyobjc-framework-SystemConfiguration =
+    callPackage ../development/python-modules/pyobjc-framework-SystemConfiguration
+      { };
+
   pyobjc-framework-WebKit = callPackage ../development/python-modules/pyobjc-framework-WebKit { };
 
   pyobjc-framework-libdispatch =
