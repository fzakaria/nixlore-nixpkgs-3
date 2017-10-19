From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.python-fontconfig: proper name
Date: Thu, 19 Oct 2017 10:34:12 +0000
Message-ID: <30576.patch.8656a3dcc03e@nixpkgs.nixlore.dev>
In-Reply-To: <30576@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576/commits/8656a3dcc03e453f5416837ffdea69e49b24d9ed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fontconfig/default.nix     | 21 -------------------
 .../python-fontconfig/default.nix             | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +---
 3 files changed, 22 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fontconfig/default.nix
 create mode 100644 pkgs/development/python-modules/python-fontconfig/default.nix

diff --git a/pkgs/development/python-modules/fontconfig/default.nix b/pkgs/development/python-modules/fontconfig/default.nix
deleted file mode 100644
index 4097f2750f84..000000000000
--- a/pkgs/development/python-modules/fontconfig/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, fontconfig }:
-
-buildPythonPackage rec {
-  pname = "Python-fontconfig";
-  version = "0.5.1";
-  name = "${pname}-${version}";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "154rfd0ygcbj9y8m32n537b457yijpfx9dvmf76vi0rg4ikf7kxp";
-  };
-
-  propagatedBuildInputs = [ fontconfig ];
-
-  meta = {
-    homepage = https://github.com/Vayn/python-fontconfig;
-    description = "Python binding for Fontconfig";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ gnidorah ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
new file mode 100644
index 000000000000..4097f2750f84
--- /dev/null
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, fontconfig }:
+
+buildPythonPackage rec {
+  pname = "Python-fontconfig";
+  version = "0.5.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "154rfd0ygcbj9y8m32n537b457yijpfx9dvmf76vi0rg4ikf7kxp";
+  };
+
+  propagatedBuildInputs = [ fontconfig ];
+
+  meta = {
+    homepage = https://github.com/Vayn/python-fontconfig;
+    description = "Python binding for Fontconfig";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c57ae2a55dd2..7fd1e6b6c926 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -535,9 +535,7 @@ in {
     };
   } else null;
 
-  fontconfig = callPackage ../development/python-modules/fontconfig {
-    fontconfig = pkgs.fontconfig;
-  };
+  python-fontconfig = callPackage ../development/python-modules/python-fontconfig { };
 
   funcsigs = callPackage ../development/python-modules/funcsigs { };
 
