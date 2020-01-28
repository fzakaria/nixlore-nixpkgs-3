From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sphinx-autodoc-annotation: init at 1.0-1
Date: Tue, 28 Jan 2020 09:54:42 +0000
Message-ID: <78689.patch.8c2aee4c1cff@nixpkgs.nixlore.dev>
In-Reply-To: <78689@nixpkgs.nixlore.dev>
References: <78689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78689/commits/8c2aee4c1cffc751c6b8b3b923e3d00f791f02f8
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-autodoc-annotation/default.nix     | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-autodoc-annotation/default.nix

diff --git a/pkgs/development/python-modules/sphinx-autodoc-annotation/default.nix b/pkgs/development/python-modules/sphinx-autodoc-annotation/default.nix
new file mode 100644
index 000000000000..91242a53eb19
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-autodoc-annotation/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, sphinx }:
+
+buildPythonPackage rec {
+  pname = "sphinx-autodoc-annotation";
+  version = "1.0-1";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4a3d03081efe1e5f2bc9b9d00746550f45b9f543b0c79519c523168ca7f7d89a";
+  };
+  
+  propagatedBuildInputs = [ sphinx ];
+  
+  meta = with lib; {
+    description = "Use Python 3 annotations in sphinx-enabled docstrings";
+    homepage = "https://github.com/hsoft/sphinx-autodoc-annotation";
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..bc3cd43e6d12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5440,6 +5440,8 @@ in {
 
   sphinx-argparse = callPackage ../development/python-modules/sphinx-argparse { };
 
+  sphinx-autodoc-annotation = callPackage ../development/python-modules/sphinx-autodoc-annotation { };
+
   sphinxcontrib-websupport = callPackage ../development/python-modules/sphinxcontrib-websupport { };
 
   hieroglyph = callPackage ../development/python-modules/hieroglyph { };
