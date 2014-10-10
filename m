From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] phonon: upgrade to 4.8.0 and add Qt5 support
Date: Fri, 10 Oct 2014 14:10:28 +0000
Message-ID: <4459.patch.773bd76a6e8f@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459/commits/773bd76a6e8f5976b92cd4d8f74fb9358b440dbe
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/phonon/default.nix | 16 +++++++++-------
 pkgs/top-level/all-packages.nix               |  9 ++++++++-
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/phonon/default.nix b/pkgs/development/libraries/phonon/default.nix
index 7fd99ab0244a..9e058be48dc1 100644
--- a/pkgs/development/libraries/phonon/default.nix
+++ b/pkgs/development/libraries/phonon/default.nix
@@ -1,25 +1,27 @@
-{ stdenv, fetchurl, cmake, automoc4, qt4, pulseaudio }:
+{ stdenv, fetchurl, cmake, automoc4, qt, pulseaudio, useQt5 ? false }:
 
 let
-  v = "4.7.2";
+  v = "4.8.0";
 in
 
 stdenv.mkDerivation rec {
-  name = "phonon-${v}";
+  name = if useQt5 then "phonon4qt5-${v}" else "phonon-${v}";
 
   src = fetchurl {
-    url = "mirror://kde/stable/phonon/${v}/${name}.tar.xz";
-    sha256 = "1ghidabmi6vnnmz8q272qi259nb8bbqlbayqk52ln98fs8s9g7l1";
+    url = "mirror://kde/stable/phonon/${v}/phonon-${v}.tar.xz";
+    sha256 = "096m3v4i7gmn0870l1bifna5bwbii6xrdk29i98s9i9zr1k2mjrv";
   };
 
-  buildInputs = [ qt4 pulseaudio ];
+  buildInputs = [ qt pulseaudio ];
 
   nativeBuildInputs = [ cmake automoc4 ];
 
+  cmakeFlags = with stdenv.lib; optional useQt5 "-DPHONON_BUILD_PHONON4QT5=ON";
+
   meta = {
     homepage = http://phonon.kde.org/;
     description = "Multimedia API for Qt";
     license = stdenv.lib.licenses.lgpl2;
     platforms = stdenv.lib.platforms.linux;
-  };  
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7d8250f74c2..95dff11284c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6294,7 +6294,14 @@ let
 
   pdf2xml = callPackage ../development/libraries/pdf2xml {} ;
 
-  phonon = callPackage ../development/libraries/phonon { };
+  phonon = callPackage ../development/libraries/phonon {
+    qt = qt4;
+  };
+
+  phonon4qt5 = callPackage ../development/libraries/phonon {
+    qt = qt53;
+    useQt5 = true;
+  };
 
   phonon_backend_gstreamer = callPackage ../development/libraries/phonon-backend-gstreamer { };
 
