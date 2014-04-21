From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add bedup, a deduplcation program for btrfs.
Date: Mon, 21 Apr 2014 08:11:56 +0000
Message-ID: <2339.patch.5ae1e29e1b64@nixpkgs.nixlore.dev>
In-Reply-To: <2339@nixpkgs.nixlore.dev>
References: <2339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2339/commits/5ae1e29e1b64fba69f21531f5787626606b6c187
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bedup/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 pkgs/top-level/python-packages.nix       | 15 +++++++++++++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/filesystems/bedup/default.nix

diff --git a/pkgs/tools/filesystems/bedup/default.nix b/pkgs/tools/filesystems/bedup/default.nix
new file mode 100644
index 000000000000..a3fcdf56569b
--- /dev/null
+++ b/pkgs/tools/filesystems/bedup/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, python27Packages, btrfsProgs }:
+
+let
+  python = python27Packages;
+in
+python.buildPythonPackage rec {
+  name = "bedup-${version}";
+  version = "v0.9.0-29-g5189e16";
+
+  src = fetchurl {
+     url = "https://github.com/g2p/bedup/archive/master.tar.gz";
+     sha256 = "1c5053fxlinhl0nkn93c4g5m2wjxh4drs0za4g924zyk01gxl7zw";
+  };
+
+  python_deps = [ python.cffi python.pycparser python.contextlib2 python.sqlalchemy8 python.pyxdg python.alembic ];
+  pythonPath = python_deps;
+  buildInputs = [ btrfsProgs ];
+  propagatedBuildInputs = python_deps;
+
+  doCheck = false;
+
+  meta = {
+    description = "Btrfs deduplication";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6726eb2551ce..ee05dde5681b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2902,6 +2902,8 @@ let
 
   metaocaml_3_09 = callPackage ../development/compilers/ocaml/metaocaml-3.09.nix { };
 
+  bedup = callPackage ../tools/filesystems/bedup/default.nix { };
+
   ber_metaocaml_003 = callPackage ../development/compilers/ocaml/ber-metaocaml-003.nix { };
 
   mkOcamlPackages = ocaml: self: let callPackage = newScope self; in rec {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cad808ba697..e850d8dc4126 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1089,6 +1089,21 @@ pythonPackages = modules // import ./python-packages-generated.nix {
     };
   };
 
+  contextlib2 = buildPythonPackage rec {
+    name = "contextlib2-0.4.0";
+
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/c/contextlib2/${name}.tar.gz";
+      md5 = "ea687207db25f65552061db4a2c6727d";
+    };
+    doCheck = false;
+
+    buildInputs = [ ];
+
+    meta = {
+    };
+  };
+
   cffi = buildPythonPackage rec {
     name = "cffi-0.7.2";
 
