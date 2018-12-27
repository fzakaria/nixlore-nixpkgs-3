From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Thu, 27 Dec 2018 14:48:50 +0000
Message-ID: <52968.patch.943343650653@nixpkgs.nixlore.dev>
In-Reply-To: <52968@nixpkgs.nixlore.dev>
References: <52968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52968/commits/943343650653a7956f969842c20e9924155b535d
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that the default sip and alternative sips do not have common files.
---
 pkgs/development/python-modules/pyqt/5.x.nix  | 10 +++---
 .../python-modules/sip/default.nix            | 31 ++++++++++++++-----
 2 files changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 14d7bddbb709..e867927a1dab 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -8,9 +8,9 @@ let
   pname = "PyQt";
   version = "5.11.3";
 
-  inherit (pythonPackages) buildPythonPackage python isPy3k dbus-python enum34;
+  inherit (pythonPackages) buildPythonPackage python isPy3k dbus-python enum34 sip;
 
-  sip = pythonPackages.sip.override { sip-module = "PyQt5.sip"; };
+  pyqt5-sip = sip.override { sipModule = "PyQt5.sip"; };
 
 in buildPythonPackage {
   pname = pname;
@@ -32,9 +32,9 @@ in buildPythonPackage {
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ pkgconfig qmake lndir ];
+  nativeBuildInputs = [ pkgconfig qmake lndir sip ];
 
-  buildInputs = [ dbus sip ];
+  buildInputs = [ dbus ];
 
   propagatedBuildInputs = [
     qtbase qtsvg qtwebkit qtwebengine
@@ -67,7 +67,7 @@ in buildPythonPackage {
   '';
 
   postInstall = ''
-    ln -s ${sip}/${python.sitePackages}/PyQt5/sip.* $out/${python.sitePackages}/PyQt5/
+    ln -s ${pyqt5-sip}/${python.sitePackages}/PyQt5/* $out/${python.sitePackages}/PyQt5/
     for i in $out/bin/*; do
       wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
     done
diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index 2b034897a784..1e4f930b7f52 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -1,7 +1,11 @@
-{ lib, fetchurl, buildPythonPackage, python, isPyPy, sip-module ? "sip" }:
+{ lib, fetchurl, buildPythonPackage, python, isPyPy
+, sipModule ? "sip"
+, withModule ? true
+, withTools ? sipModule == "sip"
+}:
 
 buildPythonPackage rec {
-  pname = sip-module;
+  pname = sipModule;
   version = "4.19.13";
   format = "other";
 
@@ -12,12 +16,23 @@ buildPythonPackage rec {
     sha256 = "0pniq03jk1n5bs90yjihw3s3rsmjd8m89y9zbnymzgwrcl2sflz3";
   };
 
-  configurePhase = ''
-    ${python.executable} ./configure.py \
-      --sip-module ${sip-module} \
-      -d $out/lib/${python.libPrefix}/site-packages \
-      -b $out/bin -e $out/include
-  '';
+  nativeBuildInputs = [ python ];
+
+  configureScript = "python configure.py";
+
+  configureFlags = (
+    if (!withModule) then [ "--no-module" ] else [
+      "--sip-module" sipModule
+      "-d" "${placeholder "out"}/${python.sitePackages}"
+    ]
+  ) ++ (
+    if (!withTools) then [ "--no-tools" ] else [
+      "-b" "${placeholder "out"}/bin"
+      "-e" "${placeholder "out"}/include"
+    ]
+  );
+
+  dontAddPrefix = true;
 
   enableParallelBuilding = true;
 
