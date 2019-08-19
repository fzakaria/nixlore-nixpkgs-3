From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Created python3Packages.tiledb
Date: Mon, 19 Aug 2019 11:02:05 +0000
Message-ID: <66900.patch.72190c0363a8@nixpkgs.nixlore.dev>
In-Reply-To: <66900@nixpkgs.nixlore.dev>
References: <66900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66900/commits/72190c0363a8f6bd53fae9b09597de4c07113d8a
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/tiledb/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/tiledb/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ebc58aa8d73a..bec3aed43371 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7007,6 +7007,7 @@
     githubId = 2130305;
     name = "Marek Fajkus";
   };
+
   melling = {
     email = "mattmelling@fastmail.com";
     github = "mattmelling";
@@ -7018,5 +7019,10 @@
     github = "wd15";
     githubId = 1986844;
     name = "Daniel Wheeler";
+
+  Rakesh4G = {
+    email = "rakeshgupta4u@gmail.com";
+    github = "Rakesh4G";
+    name = "Rakesh Gupta";
   };
 }
diff --git a/pkgs/development/python-modules/tiledb/default.nix b/pkgs/development/python-modules/tiledb/default.nix
new file mode 100644
index 000000000000..6f302e4a9f67
--- /dev/null
+++ b/pkgs/development/python-modules/tiledb/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, pytest-dependency
+, buildPythonPackage
+, fetchPypi
+, setuptools_scm
+, tiledb
+}:
+
+buildPythonPackage rec {
+  pname = "tiledb";
+  version = "0.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "bda0ef48e6a44c091399b12ab4a7e580d2dd8294c222b301f88d7d57f47ba142";
+  };
+
+  nativeBuildInputs = [
+    setuptools_scm
+  ];
+
+  propagatedBuildInputs = [
+    pytest-dependency
+  ];
+
+  checkInputs = [
+    tiledb
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "TileDB-Py is the official Python interface to TileDB";
+    homepage = https://github.com/TileDB-Inc/TileDB-Py;
+    license = licenses.mit;
+    maintainers = with maintainers; [ Rakesh4G ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index daf9f5e70cf2..4e7da4d2dd19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6187,6 +6187,8 @@ in {
   runway-python = callPackage ../development/python-modules/runway-python { };
 
   pyprof2calltree = callPackage ../development/python-modules/pyprof2calltree { };
+  
+  tiledb = callPackage ../development/python-modules/tiledb { inherit (pkgs) ;};
 });
 
 in fix' (extends overrides packages)
