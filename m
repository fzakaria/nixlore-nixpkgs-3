From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.jupyterlab: 0.35.6 -> 1.0.9
Date: Sun, 25 Aug 2019 03:19:50 +0000
Message-ID: <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423/commits/8b0d8d650ff18ce656f0cde8d9c6e7e5d943bab3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And move it to pkgs.jupyterlab
---
 .../editors/jupyterlab/default.nix            | 35 +++++++++++++++
 .../python-modules/jupyterlab/default.nix     | 43 -------------------
 pkgs/top-level/all-packages.nix               |  5 ++-
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 40 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/applications/editors/jupyterlab/default.nix
 delete mode 100644 pkgs/development/python-modules/jupyterlab/default.nix

diff --git a/pkgs/applications/editors/jupyterlab/default.nix b/pkgs/applications/editors/jupyterlab/default.nix
new file mode 100644
index 000000000000..60d7ae5f8116
--- /dev/null
+++ b/pkgs/applications/editors/jupyterlab/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jupyterlab_server
+, notebook
+, pythonOlder
+, fetchpatch
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterlab";
+  version = "1.0.9";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1hpqlgadswxivqvhnz7m3z000lgs4q11fbklzc8vzy1fpicg1dp8";
+  };
+
+  propagatedBuildInputs = [ jupyterlab_server notebook ];
+
+  makeWrapperArgs = [
+    "--set" "JUPYTERLAB_DIR" "$out/share/jupyter/lab"
+  ];
+
+  # Depends on npm
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Jupyter lab environment notebook server extension.";
+    license = with licenses; [ bsd3 ];
+    homepage = "https://jupyter.org/";
+    maintainers = with maintainers; [ zimbatm costrouc ];
+  };
+}
diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
deleted file mode 100644
index db8c5b774e41..000000000000
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, jupyterlab_server
-, notebook
-, pythonOlder
-, fetchpatch
-}:
-
-buildPythonPackage rec {
-  pname = "jupyterlab";
-  version = "0.35.6";
-  disabled = pythonOlder "3.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "2ec845845d51221e39d0d753884a19342c953f39febf3148a68631bf57ecb774";
-  };
-
-  propagatedBuildInputs = [ jupyterlab_server notebook ];
-
-  makeWrapperArgs = [
-    "--set" "JUPYTERLAB_DIR" "$out/share/jupyter/lab"
-  ];
-
-  patches = [
-    (fetchpatch {
-      name = "bump-jupyterlab_server-version";
-      url = https://github.com/jupyterlab/jupyterlab/commit/3b8d451e6f9a4c609e60cde5fbb3cc84aae79951.patch;
-      sha256 = "08vv6rp1k5fbmvj4v9x1d9zb6ymm9pv8ml80j7p45r9fay34rndf";
-    })
-  ];
-
-  # Depends on npm
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Jupyter lab environment notebook server extension.";
-    license = with licenses; [ bsd3 ];
-    homepage = "https://jupyter.org/";
-    maintainers = with maintainers; [ zimbatm costrouc ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6985379ae65..b674cac86b6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4121,8 +4121,11 @@ in
     let pythonPkgs = python3.pkgs.overrideScope' (self: super: {
       jsonschema = self.jsonschema3;
     }); in {
+      jupyterlab = pythonPkgs.callPackage ../applications/editors/jupyterlab {
+        inherit jupyterlab_server;
+      };
       jupyterlab_server = pythonPkgs.callPackage ../servers/jupyterlab { };
-    }) jupyterlab_server;
+    }) jupyterlab jupyterlab_server;
 
   jwhois = callPackage ../tools/networking/jwhois { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ab2415c3d06..30209968b511 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2498,7 +2498,7 @@ in {
 
   jupyterlab_server = throw "pkgs.python3.pkgs.jupyterlab_server has moved to pkgs.jupyterlab_server";
 
-  jupyterlab = callPackage ../development/python-modules/jupyterlab {};
+  jupyterlab = throw "python3.pkgs.jupyterlab has moved to pkgs.jupyterlab";
 
   jupytext = callPackage ../development/python-modules/jupytext { };
 
