From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] Add pyenv
Date: Fri, 11 Sep 2015 00:36:14 +0000
Message-ID: <9784.patch.63b3d68c8932@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/63b3d68c89326794b905baf8690397b6632238f4
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyenv/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++---
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyenv/default.nix

diff --git a/pkgs/development/python-modules/pyenv/default.nix b/pkgs/development/python-modules/pyenv/default.nix
new file mode 100644
index 000000000000..94c1f96de2c3
--- /dev/null
+++ b/pkgs/development/python-modules/pyenv/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+    name = "pyenv-${version}";
+    version = "20150901";
+
+    src = fetchurl {
+        url = "https://github.com/yyuu/pyenv/archive/v${version}.tar.gz";
+        sha256 = "1vmhk4sc8sgwbfwzypj4bbfmxk37g83a2mmzwa4n6z5li7nbik4d";
+    };
+
+    phases = "unpackPhase installPhase";
+
+    installPhase = ''
+      copy() {
+          mkdir -p $out/share/
+          cp -r $@ $out/share/
+      }
+
+      copy bin libexec completions plugins pyenv.d
+
+      mkdir -p $out/bin/
+      ln -s ../share/libexec/pyenv $out/bin/pyenv
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da574c93fed4..dd99bbbf4c12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -721,7 +721,7 @@ let
 
   bc = callPackage ../tools/misc/bc { };
 
-  bdf2psf = callPackage ../tools/misc/bdf2psf { };  
+  bdf2psf = callPackage ../tools/misc/bdf2psf { };
 
   bcache-tools = callPackage ../tools/filesystems/bcache-tools { };
 
@@ -2767,6 +2767,8 @@ let
 
   pydb = callPackage ../development/tools/pydb { };
 
+  pyenv = callPackage ../development/python/pyenv { };
+
   pystringtemplate = callPackage ../development/python-modules/stringtemplate { };
 
   pythonDBus = dbus_python;
@@ -6289,8 +6291,8 @@ let
   freealut = callPackage ../development/libraries/freealut { };
 
   freeglut = callPackage ../development/libraries/freeglut { };
-  
-  freenect = callPackage ../development/libraries/freenect { 
+
+  freenect = callPackage ../development/libraries/freenect {
       inherit (xlibs) libXi libXmu;
   };
 
