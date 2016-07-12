From: "awjamison" <andrew.william.jamison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyqt5: 5.5.1 -> 5.6
Date: Tue, 12 Jul 2016 04:40:56 +0000
Message-ID: <16877.patch.c3ddee317ca6@nixpkgs.nixlore.dev>
In-Reply-To: <16877@nixpkgs.nixlore.dev>
References: <16877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16877/commits/c3ddee317ca6de7bf9d7dfaccec47899144954a9
X-GitHub-Login: awjamison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix |  6 ++---
 pkgs/development/python-modules/sip/4.18.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 pkgs/top-level/python-packages.nix           |  4 ++-
 4 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/sip/4.18.nix

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 71fb5cb36570..4a79603cf19c 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -2,7 +2,7 @@
 , lndir, makeWrapper, qmakeHook }:
 
 let
-  version = "5.5.1";
+  version = "5.6";
 in stdenv.mkDerivation {
   name = "${python.libPrefix}-PyQt-${version}";
 
@@ -15,8 +15,8 @@ in stdenv.mkDerivation {
   };
 
   src = fetchurl {
-    url = "mirror://sourceforge/pyqt/PyQt5/PyQt-${version}/PyQt-gpl-${version}.tar.gz";
-    sha256 = "11l3pm0wkwkxzw4n3022iid3yyia5ap4l0ny1m5ngkzzzfafyw0a";
+    url = "mirror://sourceforge/pyqt/PyQt5/PyQt-${version}/PyQt5_gpl-${version}.tar.gz";
+    sha256 = "1qgh42zsr9jppl9k7fcdbhxcd1wrb7wyaj9lng9nxfa19in1lj1f";
   };
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/sip/4.18.nix b/pkgs/development/python-modules/sip/4.18.nix
new file mode 100644
index 000000000000..7b9e2eed0f70
--- /dev/null
+++ b/pkgs/development/python-modules/sip/4.18.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, python, isPyPy }:
+
+if isPyPy then throw "sip not supported for interpreter ${python.executable}" else stdenv.mkDerivation rec {
+  name = "sip-4.18";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/pyqt/sip/${name}/${name}.tar.gz";
+    sha256 = "0lj5f581dkwswlwpg7lbicqf940dvrp8vjbkhmyywd99ynxb4zcc";
+  };
+
+  configurePhase = ''
+    ${python.executable} ./configure.py \
+      -d $out/lib/${python.libPrefix}/site-packages \
+      -b $out/bin -e $out/include
+  '';
+
+  buildInputs = [ python ];
+
+  passthru.pythonPath = [];
+
+  meta = with stdenv.lib; {
+    description = "Creates C++ bindings for Python modules";
+    homepage    = "http://www.riverbankcomputing.co.uk/";
+    license     = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lovek323 sander urkud ];
+    platforms   = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 621aaca850c0..2e4873e07deb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9907,6 +9907,8 @@ in
 
   pyqt4 = pythonPackages.pyqt4;
 
+  pyqt5 = pythonPackages.pyqt5;
+
   pysideApiextractor = pythonPackages.pysideApiextractor;
 
   pysideGeneratorrunner = pythonPackages.pysideGeneratorrunner;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4dacb957fbf..db97890b5859 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -281,7 +281,7 @@ in modules // {
   };
 
   pyqt5 = pkgs.qt55.callPackage ../development/python-modules/pyqt/5.x.nix {
-    sip = self.sip_4_16;
+    sip = self.sip_4_18;
     pythonDBus = self.dbus;
     python = self.python;
   };
@@ -323,6 +323,8 @@ in modules // {
 
   sip_4_16 = callPackage ../development/python-modules/sip/4.16.nix { };
 
+  sip_4_18 = callPackage ../development/python-modules/sip/4.18.nix { };
+
   tables = callPackage ../development/python-modules/tables {
     hdf5 = pkgs.hdf5.override { zlib = pkgs.zlib; };
   };
