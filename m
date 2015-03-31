From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] update slowaes to 0.1a1 and drop redundant package
Date: Tue, 31 Mar 2015 20:34:08 +0000
Message-ID: <7110.patch.e98da366e083@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/e98da366e083212e7164cbda7f26afa548927520
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slowaes/default.nix           | 16 ----------------
 pkgs/top-level/all-packages.nix                  |  2 --
 pkgs/top-level/python-packages.nix               | 16 ++++++++++++++++
 3 files changed, 16 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/python-modules/slowaes/default.nix

diff --git a/pkgs/development/python-modules/slowaes/default.nix b/pkgs/development/python-modules/slowaes/default.nix
deleted file mode 100644
index e45ffdfb2e17..000000000000
--- a/pkgs/development/python-modules/slowaes/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, fetchurl, buildPythonPackage }:
-
-buildPythonPackage rec {
-  name = "slowaes-0.1a1";
-
-  src = fetchurl {
-    url = "https://pypi.python.org/packages/source/s/slowaes/${name}.tar.gz";
-    sha256 = "83658ae54cc116b96f7fdb12fdd0efac3a4e8c7c7064e3fac3f4a881aa54bf09";
-  };
-
-  meta = {
-    homepage = "http://code.google.com/p/slowaes/";
-    description = "AES implemented in pure python";
-    license = stdenv.lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf2f907ebca..eb5def074466 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8956,8 +8956,6 @@ let
 
   setuptools = pythonPackages.setuptools;
 
-  slowaes = callPackage ../development/python-modules/slowaes { };
-
   wxPython = pythonPackages.wxPython;
   wxPython28 = pythonPackages.wxPython28;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c9a6698f1d..7f2c446bd562 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16293,6 +16293,22 @@ let
     };
   });
 
+  slowaes = buildPythonPackage rec {
+    name = "slowaes-0.1a1";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/s/slowaes/${name}.tar.gz";
+      sha256 = "02dzajm83a7lqgxf6r3hgj64wfmcxz8gs4nvgxpvj5n19kjqlrc3";
+  };
+
+    meta = with stdenv.lib;
+      { homepage = "http://code.google.com/p/slowaes/";
+        description = "AES implemented in pure python";
+        license = licenses.asl20;
+        maintainers = [ maintainers.emery ];
+      };
+  };
+
   smartdc = buildPythonPackage rec {
     name = "smartdc-0.1.12";
 
