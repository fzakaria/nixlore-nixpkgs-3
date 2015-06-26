From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k9copy: fixed attributes to evaluate with current master
Date: Fri, 26 Jun 2015 10:15:31 +0000
Message-ID: <8517.patch.86dbc9b5e2f1@nixpkgs.nixlore.dev>
In-Reply-To: <8517@nixpkgs.nixlore.dev>
References: <8517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8517/commits/86dbc9b5e2f11de545a64cd17afd5d76e34081ac
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/k9copy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/k9copy/default.nix b/pkgs/applications/video/k9copy/default.nix
index ad5dc58cbebb..70558eb39a4c 100644
--- a/pkgs/applications/video/k9copy/default.nix
+++ b/pkgs/applications/video/k9copy/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, cmake, automoc4, kf5, dvdauthor, xineLib, libmpeg2, libav,
-libdvdread, libdvdnav, dvdplusrwtools }:
+{ stdenv, fetchurl, cmake, automoc4, qt5, kf5, dvdauthor, xineLib, libmpeg2, libav,
+libdvdread, libdvdnav, dvdplusrwtools, phonon_qt5 }:
 
 stdenv.mkDerivation rec {
   version = "3.0.3";
@@ -31,12 +31,12 @@ stdenv.mkDerivation rec {
     libdvdnav
     dvdplusrwtools
     automoc4
+    phonon_qt5
   ] ++ (with kf5; [
     extra-cmake-modules
     kio
     solid
-    scope.Phonon4Qt5
-    scope.Qt5X11Extras
+    qt5.x11extras
     kiconthemes
     ki18n
     kdesu
