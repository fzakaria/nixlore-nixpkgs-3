From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: pyqt4: add needed inputs
Date: Fri, 30 Oct 2015 00:06:35 +0000
Message-ID: <10705.patch.82abc6a57fdc@nixpkgs.nixlore.dev>
In-Reply-To: <10705@nixpkgs.nixlore.dev>
References: <10705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10705/commits/82abc6a57fdc314ba053916b14b8dca975680fce
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/4.x.nix | 15 +++++++++++++--
 pkgs/top-level/all-packages.nix              |  4 +++-
 pkgs/top-level/python-packages.nix           |  1 +
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/4.x.nix b/pkgs/development/python-modules/pyqt/4.x.nix
index 92b74c952fac..974422d2c370 100644
--- a/pkgs/development/python-modules/pyqt/4.x.nix
+++ b/pkgs/development/python-modules/pyqt/4.x.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, python, pythonPackages, qt4, pythonDBus, pkgconfig, lndir, makeWrapper }:
+{ stdenv, fetchurl, python, pythonPackages, qt4, pythonDBus, pkgconfig, lndir, makeWrapper
+, ApplicationServices
+}:
 
 let version = "4.11.3";
 in
@@ -10,6 +12,14 @@ stdenv.mkDerivation {
     sha256 = "11jnfjw79s0b0qdd9s6kd69w87vf16dhagbhbmwbmrp2vgf80dw5";
   };
 
+  NIX_CFLAGS_COMPILE =
+    stdenv.lib.optionalString stdenv.isDarwin "-mmacosx-version-min=10.7";
+
+  __impureHostDeps = stdenv.lib.optionals stdenv.isDarwin [
+    "/usr/lib/libiconv.dylib"
+    "/usr/lib/libiconv.2.4.0.dylib"
+  ];
+
   configurePhase = ''
     mkdir -p $out
     lndir ${pythonDBus} $out
@@ -28,7 +38,8 @@ stdenv.mkDerivation {
     ${python.executable} configure.py $configureFlags "''${configureFlagsArray[@]}"
   '';
 
-  buildInputs = [ python pkgconfig makeWrapper qt4 lndir ];
+  buildInputs = [ python pkgconfig makeWrapper qt4 lndir ]
+    ++  stdenv.lib.optionals stdenv.isDarwin [ ApplicationServices ];
 
   propagatedBuildInputs = [ pythonPackages.sip_4_16 ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df72eafdfcb7..e255c0f1a689 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8915,7 +8915,9 @@ let
 
   rhpl = callPackage ../development/python-modules/rhpl { };
 
-  pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix { };
+  pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix {
+    inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices;
+  };
 
   pysideApiextractor = callPackage ../development/python-modules/pyside/apiextractor.nix { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ca1b919e556..ef83ec6230da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -154,6 +154,7 @@ let
   pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix {
     pythonDBus = self.dbus;
     pythonPackages = self;
+    inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
   pyqt5 = callPackage ../development/python-modules/pyqt/5.x.nix {
