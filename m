From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add pycangjie
Date: Sun, 02 Feb 2014 02:25:22 +0000
Message-ID: <1660.patch.91d52e5125a6@nixpkgs.nixlore.dev>
In-Reply-To: <1660@nixpkgs.nixlore.dev>
References: <1660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1660/commits/91d52e5125a6555171d848dd9ab202a0e297871c
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycangjie/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycangjie/default.nix

diff --git a/pkgs/development/python-modules/pycangjie/default.nix b/pkgs/development/python-modules/pycangjie/default.nix
new file mode 100644
index 000000000000..3adb30240b0f
--- /dev/null
+++ b/pkgs/development/python-modules/pycangjie/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, autoconf, automake, libtool, fetchurl, bash, pkgconfig, libcangjie, sqlite, python3, cython3 }:
+
+stdenv.mkDerivation rec {
+  name = "pycangjie-1.0";
+
+  src = fetchurl {
+    url = "https://github.com/Cangjians/pycangjie/archive/v1.0.tar.gz";
+    sha256 = "1wx0m0chcpgxhj6cdxrwyi8hq05xlbap1ifs0wzb6nkglir0sb4j";
+  };
+
+  buildInputs = [ automake autoconf libtool pkgconfig libcangjie sqlite python3 cython3 ];
+
+  configureScript = "./autogen.sh";
+
+  preConfigure = ''
+    find . -name '*.sh' -exec sed -e 's@#!/bin/bash@${bash}/bin/bash@' -i '{}' ';'
+    sed -i 's@/usr@${libcangjie}@' tests/__init__.py
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "A Python wrapper to libcangjie";
+    longDescription = ''
+      pycangjie is a wrapper to libcangjie.
+    '';
+    homepage = http://cangjians.github.io/projects/pycangjie/;
+    license = "LGPLv3+";
+
+    maintainers = [ stdenv.lib.maintainers.linquize ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d49dc207133f..5b5572c119f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1702,6 +1702,8 @@ let
 
   pwnat = callPackage ../tools/networking/pwnat { };
 
+  pycangjie = callPackage ../development/python-modules/pycangjie { };
+
   pydb = callPackage ../development/tools/pydb { };
 
   pystringtemplate = callPackage ../development/python-modules/stringtemplate { };
