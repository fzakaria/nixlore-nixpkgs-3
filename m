From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.OWSLib: init at 0.16.0
Date: Wed, 28 Mar 2018 23:10:49 +0000
Message-ID: <38022.patch.fd1aa243c58b@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022/commits/fd1aa243c58bd6e506791b785792a31de2d57737
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/OWSLib/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/OWSLib/default.nix

diff --git a/pkgs/development/python-modules/OWSLib/default.nix b/pkgs/development/python-modules/OWSLib/default.nix
new file mode 100644
index 000000000000..408e6a502caa
--- /dev/null
+++ b/pkgs/development/python-modules/OWSLib/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dateutil
+, pep8
+, pillow
+, pyproj
+, pytz
+, pytest
+, pytestcov
+, requests
+, tox
+}:
+
+buildPythonPackage rec {
+  pname = "OWSLib";
+  version = "0.16.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0m05225g1sqd2i8r2riaan33953hfni9wjq7n225snhl7klsb5gc";
+  };
+
+  buildInputs = [ dateutil pep8 pillow pyproj pytz requests tox ];
+  checkInputs = [ pytest pytestcov ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Client programming with Open Geospatial Consortium (OGC) web service.";
+    license = licenses.bsd3;
+    homepage = http://geopython.github.io/OWSLib;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cad509f0de84..849b0abe5e74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10065,6 +10065,8 @@ in {
     };
   };
 
+  OWSLib = callPackage ../development/python-modules/OWSLib { };
+
   pint = buildPythonPackage rec {
     name = "pint-${version}";
     version = "0.7.2";
