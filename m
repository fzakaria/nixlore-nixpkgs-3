From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.fontconfig: suggestions by @FRidh
Date: Thu, 19 Oct 2017 10:34:11 +0000
Message-ID: <30576.patch.325d4da1c937@nixpkgs.nixlore.dev>
In-Reply-To: <30576@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576/commits/325d4da1c93795c4b149d855839c7abfe89a1731
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fontconfig/default.nix     | 21 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 22 ++++---------------
 2 files changed, 25 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/fontconfig/default.nix

diff --git a/pkgs/development/python-modules/fontconfig/default.nix b/pkgs/development/python-modules/fontconfig/default.nix
new file mode 100644
index 000000000000..4097f2750f84
--- /dev/null
+++ b/pkgs/development/python-modules/fontconfig/default.nix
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
index 5fa397d136e5..c57ae2a55dd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -535,6 +535,10 @@ in {
     };
   } else null;
 
+  fontconfig = callPackage ../development/python-modules/fontconfig {
+    fontconfig = pkgs.fontconfig;
+  };
+
   funcsigs = callPackage ../development/python-modules/funcsigs { };
 
   APScheduler = callPackage ../development/python-modules/APScheduler { };
@@ -5538,24 +5542,6 @@ in {
     };
   };
 
-  fontconfig = buildPythonPackage rec {
-    name = "Python-fontconfig-0.5.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/P/Python-fontconfig/${name}.tar.gz";
-      sha256 = "154rfd0ygcbj9y8m32n537b457yijpfx9dvmf76vi0rg4ikf7kxp";
-    };
-
-    propagatedBuildInputs = with self; [ pkgs.fontconfig ];
-
-    meta = {
-      homepage = https://github.com/Vayn/python-fontconfig;
-      description = "Python binding for Fontconfig";
-      license = stdenv.lib.licenses.gpl3;
-      maintainers = with maintainers; [ gnidorah ];
-    };
-  };
-
   frozendict = buildPythonPackage rec {
     name = "frozendict-0.5";
 
