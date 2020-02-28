From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.pytest-trio: init at 0.5.2
Date: Fri, 28 Feb 2020 21:22:41 +0000
Message-ID: <81324.patch.faa2cec4023a@nixpkgs.nixlore.dev>
In-Reply-To: <81324@nixpkgs.nixlore.dev>
References: <81324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81324/commits/faa2cec4023aa19cc4640df69b208bf79e529ff0
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-trio/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-trio/default.nix

diff --git a/pkgs/development/python-modules/pytest-trio/default.nix b/pkgs/development/python-modules/pytest-trio/default.nix
new file mode 100644
index 000000000000..db9d5e53a527
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-trio/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, trio
+, async_generator
+, pytest
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-trio";
+  version = "0.5.2";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6a50e9585ebbb0ce9ae83d33bde7865952d76c4d4b8759a0345a551f113d468c";
+  };
+
+  propagatedBuildInputs = [
+    trio
+    async_generator
+    pytest
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "Pytest plugin for trio";
+    homepage = https://github.com/python-trio/pytest-trio;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb4682001915..08cd601c596c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2378,6 +2378,8 @@ in {
 
   pytest-timeout = callPackage ../development/python-modules/pytest-timeout { };
 
+  pytest-trio = callPackage ../development/python-modules/pytest-trio { };
+
   pytest-warnings = callPackage ../development/python-modules/pytest-warnings { };
 
   pytest-watch = callPackage ../development/python-modules/pytest-watch { };
