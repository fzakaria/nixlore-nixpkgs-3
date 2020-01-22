From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cpplint: init at 1.4.5
Date: Wed, 22 Jan 2020 08:06:25 +0000
Message-ID: <78252.patch.53825c0060d3@nixpkgs.nixlore.dev>
In-Reply-To: <78252@nixpkgs.nixlore.dev>
References: <78252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78252/commits/53825c0060d3c44297b5fcc92fec4c423c597b8e
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cpplint/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/cpplint/default.nix

diff --git a/pkgs/development/python-modules/cpplint/default.nix b/pkgs/development/python-modules/cpplint/default.nix
new file mode 100644
index 000000000000..985714a679bc
--- /dev/null
+++ b/pkgs/development/python-modules/cpplint/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pytestcov
+, pythonOlder
+, pytestrunner
+}:
+
+buildPythonPackage rec {
+  pname = "cpplint";
+  version = "1.4.5";
+  disabled = pythonOlder "3.5";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08b384606136146ac1d32a2ffb60623a5dc1b20434588eaa0fa12a6e24eb3bf5";
+  };
+  
+  # fixing pytest version is not necessary
+  patchPhase = ''
+    substituteInPlace test-requirements --replace 'pytest>=4.6,<5.0' 'pytest'
+  '';
+  
+  checkInputs = [ pytestrunner pytest pytestcov];
+  
+  meta = with lib; {
+    description = "Automated checker to ensure C++ files follow Google's style guide";
+    homepage = "https://github.com/cpplint/cpplint";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a93212d0c1f..b1b61bbd3726 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -560,6 +560,8 @@ in {
 
   codespell = callPackage ../development/python-modules/codespell { };
 
+  cpplint = callPackage ../development/python-modules/cpplint { };
+
   crc32c = callPackage ../development/python-modules/crc32c { };
 
   curio = callPackage ../development/python-modules/curio { };
