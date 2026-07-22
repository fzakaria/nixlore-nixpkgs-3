From: =?utf-8?q?B=C5=82a=C5=BCej_Sowa?= <bsowa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycyphal2: init at 2.0.0.dev9
Date: Wed, 22 Jul 2026 14:07:03 +0000
Message-ID: <544567.patch.dac0fd24030a@nixpkgs.nixlore.dev>
In-Reply-To: <544567@nixpkgs.nixlore.dev>
References: <544567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544567/commits/dac0fd24030ab12e8991bc47a9833d146e5d2ca0
X-GitHub-Login: bjsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5
---
 .../python-modules/pycyphal2/default.nix      | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycyphal2/default.nix

diff --git a/pkgs/development/python-modules/pycyphal2/default.nix b/pkgs/development/python-modules/pycyphal2/default.nix
new file mode 100644
index 000000000000..119def56c523
--- /dev/null
+++ b/pkgs/development/python-modules/pycyphal2/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build system
+  setuptools,
+
+  # optional dependencies
+  ifaddr,
+  python-can,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pycyphal2";
+  version = "2.0.0.dev9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenCyphal";
+    repo = "pycyphal";
+    tag = version;
+    hash = "sha256-s4VTQ4VxZwPZHPAHYtLk7rcJ8bZHk4Wy9jP+8Q7seXc=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    pythoncan = [ python-can ] ++ python-can.optional-dependencies.serial;
+    udp = [ ifaddr ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  pythonImportsCheck = [ "pycyphal2" ];
+
+  meta = {
+    description = "Pure-Python implementation of the Cyphal protocol stack";
+    longDescription = ''
+      Cyphal in Python — decentralized real-time pub/sub with tunable reliability, service discovery, and zero configuration. Works anywhere, including baremetal MCUs.
+    '';
+    homepage = "https://opencyphal.org/";
+    changelog = "https://github.com/OpenCyphal/pycyphal/blob/${version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bjsowa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 850667da2c75..793d88f0ef90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15126,6 +15126,8 @@ self: super: with self; {
 
   pycyphal = callPackage ../development/python-modules/pycyphal { };
 
+  pycyphal2 = callPackage ../development/python-modules/pycyphal2 { };
+
   pydaikin = callPackage ../development/python-modules/pydaikin { };
 
   pydal = callPackage ../development/python-modules/pydal { };
