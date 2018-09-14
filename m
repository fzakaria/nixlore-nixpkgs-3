From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fuse: 0.2.1 -> 0.3.1 | refactor | python3 support
Date: Fri, 14 Sep 2018 17:48:40 +0000
Message-ID: <46665.patch.54d339d9d442@nixpkgs.nixlore.dev>
In-Reply-To: <46665@nixpkgs.nixlore.dev>
References: <46665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46665/commits/54d339d9d44261b9cfddf6165449cc5e3d464c7a
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fuse-python/default.nix    | 25 +++++++++++++++++
 .../python-modules/python-fuse/default.nix    | 27 -------------------
 pkgs/top-level/python-packages.nix            |  4 +--
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/fuse-python/default.nix
 delete mode 100644 pkgs/development/python-modules/python-fuse/default.nix

diff --git a/pkgs/development/python-modules/fuse-python/default.nix b/pkgs/development/python-modules/fuse-python/default.nix
new file mode 100644
index 000000000000..cf965dd244fc
--- /dev/null
+++ b/pkgs/development/python-modules/fuse-python/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchPypi, pkgconfig, fuse }:
+
+buildPythonPackage rec {
+  pname = "fuse-python";
+  version = "0.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0p1f01gah1y8skirrwsbxapz3g6drqihnkjh27b45ifg43h45g7x";
+  };
+
+  buildInputs = [ fuse ];
+  nativeBuildInputs = [ pkgconfig ];
+  
+  # no tests in the Pypi archive
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Python bindings for FUSE";
+    homepage = https://github.com/libfuse/python-fuse;
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ psyanticy ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/python-fuse/default.nix b/pkgs/development/python-modules/python-fuse/default.nix
deleted file mode 100644
index 02b86b3b33a3..000000000000
--- a/pkgs/development/python-modules/python-fuse/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, pkgconfig
-, fetchurl
-, fuse
-, buildPythonPackage
-, isPy3k
-}:
-
-buildPythonPackage rec {
-  pname = "fuse";
-  version = "0.2.1";
-
-  disabled = isPy3k;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fuse/fuse-python-${version}.tar.gz";
-    sha256 = "06rmp1ap6flh64m81j0n3a357ij2vj9zwcvvw0p31y6hz1id9shi";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ fuse ];
-
-  meta = {
-    description = "Python bindings for FUSE";
-    license = lib.licenses.lgpl21;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 157f45f3f2a9..493fed06ae25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -298,6 +298,8 @@ in {
 
   fire = callPackage ../development/python-modules/fire { };
 
+  fuse = callPackage ../development/python-modules/fuse-python { fuse = pkgs.fuse; };
+
   genanki = callPackage ../development/python-modules/genanki { };
 
   globus-sdk = callPackage ../development/python-modules/globus-sdk { };
@@ -5615,8 +5617,6 @@ in {
     };
   };
 
-  fuse = callPackage ../development/python-modules/python-fuse { fuse = pkgs.fuse; };
-
   fusepy = buildPythonPackage rec {
     name = "fusepy-2.0.4";
 
