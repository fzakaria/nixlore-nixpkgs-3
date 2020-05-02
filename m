From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meshio: init at 4.0.12
Date: Sat, 02 May 2020 03:20:52 +0000
Message-ID: <86518.patch.c7dc157b8626@nixpkgs.nixlore.dev>
In-Reply-To: <86518@nixpkgs.nixlore.dev>
References: <86518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86518/commits/c7dc157b86267d88c60597f4e3f24061d64923c6
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../meshio/add_empty_setup.patch              |  9 +++++++
 .../python-modules/meshio/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshio/add_empty_setup.patch
 create mode 100644 pkgs/development/python-modules/meshio/default.nix

diff --git a/pkgs/development/python-modules/meshio/add_empty_setup.patch b/pkgs/development/python-modules/meshio/add_empty_setup.patch
new file mode 100644
index 000000000000..967c3bcfeb16
--- /dev/null
+++ b/pkgs/development/python-modules/meshio/add_empty_setup.patch
@@ -0,0 +1,9 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..b908cbe
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,3 @@
++import setuptools
++
++setuptools.setup()
diff --git a/pkgs/development/python-modules/meshio/default.nix b/pkgs/development/python-modules/meshio/default.nix
new file mode 100644
index 000000000000..6c5af5c03a69
--- /dev/null
+++ b/pkgs/development/python-modules/meshio/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools, numpy, netcdf4, h5py, importlib-metadata }:
+
+buildPythonPackage rec {
+  pname = "meshio";
+  version = "4.0.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0vjq8f0cqwy3qnh8j7zj8cqy5dmyzln8gncqji42ya8z31mhagib";
+  };
+
+  propagatedBuildInputs = [ importlib-metadata numpy netcdf4 h5py ];
+
+  patches = [
+    ./add_empty_setup.patch
+  ];
+
+  meta = with lib; {
+    description = "I/O for mesh files";
+    homepage = "https://github.com/nschloe/meshio";
+    license = licenses.mit;
+    maintainers = [ maintainers.wulfsta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5548f8c75a7d..9fc2ffe92c2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -941,6 +941,8 @@ in {
 
   python-mpv-jsonipc = callPackage ../development/python-modules/python-mpv-jsonipc { };
 
+  meshio = callPackage ../development/python-modules/meshio { };
+
   msal = callPackage ../development/python-modules/msal { };
 
   msal-extensions = callPackage ../development/python-modules/msal-extensions { };
