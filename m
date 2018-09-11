From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/37] pythonPackages.flake8-docstrings: init at 1.3.0
Date: Tue, 11 Sep 2018 17:07:48 +0000
Message-ID: <46531.patch.57f682c0195c@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/57f682c0195c945973112f436c19d4b690e04f56
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - full tests pass
 - fetchPypi
 - full meta
---
 .../flake8-docstrings/default.nix             | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-docstrings/default.nix

diff --git a/pkgs/development/python-modules/flake8-docstrings/default.nix b/pkgs/development/python-modules/flake8-docstrings/default.nix
new file mode 100644
index 000000000000..d8dc0e9b6577
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-docstrings/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, flake8
+, pydocstyle
+, flake8-polyfill
+}:
+
+buildPythonPackage rec {
+  version = "1.3.0";
+  pname = "flake8-docstrings";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4e0ce1476b64e6291520e5570cf12b05016dd4e8ae454b8a8a9a48bc5f84e1cd";
+  };
+
+  propagatedBuildInputs = [ flake8 pydocstyle flake8-polyfill ];
+
+  checkPhase = ''
+   flake8 flake8_docstrings.py
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://gitlab.com/pycqa/flake8-docstrings;
+    description = "Extension for flake8 which uses pydocstyle to check docstrings";
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01a34d54f01b..817ac394ab96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5225,6 +5225,8 @@ in {
 
   flake8-debugger = callPackage ../development/python-modules/flake8-debugger { };
 
+  flake8-docstrings = callPackage ../development/python-modules/flake8-docstrings { };
+
   flake8-future-import = callPackage ../development/python-modules/flake8-future-import { };
 
   flake8-import-order = callPackage ../development/python-modules/flake8-import-order { };
