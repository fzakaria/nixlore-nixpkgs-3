From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.pyee: init at 7.0.1
Date: Fri, 28 Feb 2020 21:22:43 +0000
Message-ID: <81324.patch.7789fdfbb7fc@nixpkgs.nixlore.dev>
In-Reply-To: <81324@nixpkgs.nixlore.dev>
References: <81324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81324/commits/7789fdfbb7fc46b2a16405dedb36c52619f43405
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyee/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyee/default.nix

diff --git a/pkgs/development/python-modules/pyee/default.nix b/pkgs/development/python-modules/pyee/default.nix
new file mode 100644
index 000000000000..2f95d51dbef4
--- /dev/null
+++ b/pkgs/development/python-modules/pyee/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, vcversioner
+, pytest-asyncio
+, pytestrunner
+, pytest-trio
+}:
+
+buildPythonPackage rec {
+  pname = "pyee";
+  version = "7.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b0e5b89b17c8bd52a3c6517a545187907a8c69ce90169d29ebd8d2d5d7e4bc7d";
+  };
+
+  buildInputs = [
+    vcversioner
+    pytest-asyncio
+    pytestrunner
+    pytest-trio
+  ];
+
+  meta = with lib; {
+    description = "A port of node.js's EventEmitter to python";
+    homepage = https://github.com/jfhbrook/pyee;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78fda3cd9ac9..4d60e2904db5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1953,6 +1953,8 @@ in {
 
   pyechonest = callPackage ../development/python-modules/pyechonest { };
 
+  pyee = callPackage ../development/python-modules/pyee { };
+
   pyepsg = callPackage ../development/python-modules/pyepsg { };
 
   billiard = callPackage ../development/python-modules/billiard { };
