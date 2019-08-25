From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.jupyterlab_server: 0.3.0 -> 1.0.6
Date: Sun, 25 Aug 2019 03:19:49 +0000
Message-ID: <67423.patch.756974f508e5@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423/commits/756974f508e5415d5702c73281d858d7f1b0a88a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And move it to pkgs.jupyterlab_server
---
 .../jupyterlab_server/default.nix             | 38 ------------------
 pkgs/servers/jupyterlab/default.nix           | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++++
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 47 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/jupyterlab_server/default.nix
 create mode 100644 pkgs/servers/jupyterlab/default.nix

diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
deleted file mode 100644
index b74e31c39f35..000000000000
--- a/pkgs/development/python-modules/jupyterlab_server/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchPypi
-, notebook
-, jsonschema
-, pythonOlder
-, requests
-, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "jupyterlab_server";
-  version = "0.3.0";
-  disabled = pythonOlder "3.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "13b728z5ls0g3p1gq5hvfqg7302clxna5grvgjfwbfzss0avlpjc";
-  };
-
-  checkInputs = [ requests pytest ];
-  propagatedBuildInputs = [ notebook jsonschema ];
-
-  # test_listing test fails
-  # this is a new package and not all tests pass
-  doCheck = false;
-
-  checkPhase = ''
-    pytest
-  '';
-
-  meta = with stdenv.lib; {
-    description = "JupyterLab Server";
-    homepage = https://jupyter.org;
-    license = licenses.bsdOriginal;
-    maintainers = [ maintainers.costrouc ];
-  };
-}
diff --git a/pkgs/servers/jupyterlab/default.nix b/pkgs/servers/jupyterlab/default.nix
new file mode 100644
index 000000000000..0a991b9a611f
--- /dev/null
+++ b/pkgs/servers/jupyterlab/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, notebook
+, jsonschema
+, pythonOlder
+, requests
+, pytest
+, json5
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterlab_server";
+  version = "1.0.6";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bax8iqwcc5p02h5ysdc48zvx7ll5jfzfsybhb3lfvyfpwkpb5yh";
+  };
+
+  checkInputs = [ requests pytest ];
+  propagatedBuildInputs = [ notebook jsonschema json5 ];
+
+  # test_listing test fails
+  # this is a new package and not all tests pass
+  doCheck = false;
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with stdenv.lib; {
+    description = "JupyterLab Server";
+    homepage = https://jupyter.org;
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a61a26f7b4ae..e6985379ae65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4117,6 +4117,13 @@ in
 
   jupyter-kernel = callPackage ../applications/editors/jupyter/kernel.nix { };
 
+  inherit (
+    let pythonPkgs = python3.pkgs.overrideScope' (self: super: {
+      jsonschema = self.jsonschema3;
+    }); in {
+      jupyterlab_server = pythonPkgs.callPackage ../servers/jupyterlab { };
+    }) jupyterlab_server;
+
   jwhois = callPackage ../tools/networking/jwhois { };
 
   k2pdfopt = callPackage ../applications/misc/k2pdfopt { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ffa583c94af2..6ab2415c3d06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2496,7 +2496,7 @@ in {
 
   jupyterlab_launcher = callPackage ../development/python-modules/jupyterlab_launcher { };
 
-  jupyterlab_server = callPackage ../development/python-modules/jupyterlab_server { };
+  jupyterlab_server = throw "pkgs.python3.pkgs.jupyterlab_server has moved to pkgs.jupyterlab_server";
 
   jupyterlab = callPackage ../development/python-modules/jupyterlab {};
 
