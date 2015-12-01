From: "Ilya Novoselov" <ilya.novoselov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonocc-core: init at 0.16.2
Date: Tue, 01 Dec 2015 07:43:59 +0000
Message-ID: <11373.patch.b83afa1213e4@nixpkgs.nixlore.dev>
In-Reply-To: <11373@nixpkgs.nixlore.dev>
References: <11373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11373/commits/b83afa1213e4db193186be9b97fe66f88e360298
X-GitHub-Login: nullie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythonocc-core/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythonocc-core/default.nix

diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
new file mode 100644
index 000000000000..40df662d33dc
--- /dev/null
+++ b/pkgs/development/python-modules/pythonocc-core/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, python, opencascade_oce, swig, cmake, x11, mesa_noglu }:
+
+let
+   version = "0.16.2";
+   sha256 = "b508aa49ab3e8a5ed7b447b118759a270312ee3a96b4b6fc70576f7b43fc26cf";
+in
+stdenv.mkDerivation rec {
+  name = "pythonocc-core-${version}";
+  src = fetchurl {
+    url = "https://github.com/tpaviot/pythonocc-core/archive/${version}.tar.gz";
+    sha256 = sha256;
+  };
+
+  preConfigure = ''
+    # This needs to be set in preConfigure instead of cmakeFlags in order to
+    # access the $out environment variable.
+    export cmakeFlagsArray=(
+        -DOCE_INCLUDE_PATH=${opencascade_oce}/include/oce
+        -DOCE_LIB_PATH=${opencascade_oce}/lib
+        -DPYTHONOCC_INSTALL_DIRECTORY=$out/lib/${python.libPrefix}/site-packages/OCC
+    )
+  '';
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ python opencascade_oce swig cmake x11 mesa_noglu ];
+
+  meta = {
+    homepage = https://github.com/tpaviot/pythonocc-core/;
+    description = "Python wrapper for the oce C++ library";
+    license = stdenv.lib.licenses.lgpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b41a391cce23..73ac28f66eb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15294,6 +15294,7 @@ in modules // {
     };
   };
 
+  pythonocc-core = callPackage ../development/python-modules/pythonocc-core { };
 
   pytz = buildPythonPackage rec {
     name = "pytz-${version}";
