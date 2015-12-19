From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dropbox: add libGL fallback to LD_LIBRARY_PATH
Date: Sat, 19 Dec 2015 17:04:10 +0000
Message-ID: <11836.patch.bd8db38924aa@nixpkgs.nixlore.dev>
In-Reply-To: <11836@nixpkgs.nixlore.dev>
References: <11836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11836/commits/bd8db38924aa6a10d873921f07ae68c944f5f613
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes pyqt for cases where libGL is not on LD_LIBRARY_PATH, e.g. with
plain nixpkgs. fixes #11728
---
 pkgs/applications/networking/dropbox/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 71eec5a0568c..b9a855040f18 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, makeDesktopItem, makeWrapper
 , dbus_libs, gcc, glib, libdrm, libffi, libICE, libSM
-, libX11, libXmu, ncurses, popt, qt5, zlib
+, libX11, libXmu, ncurses, popt, qt5, zlib, mesa_noglu
 }:
 
 # this package contains the daemon version of dropbox
@@ -114,7 +114,8 @@ in stdenv.mkDerivation {
 
     mkdir -p "$out/bin"
     makeWrapper "$out/${appdir}/dropbox" "$out/bin/dropbox" \
-      --prefix LD_LIBRARY_PATH : "${ldpath}"
+      --prefix LD_LIBRARY_PATH : "${ldpath}" \
+      --suffix LD_LIBRARY_PATH : "${mesa_noglu}/lib"
 
     mkdir -p "$out/share/icons"
     ln -s "$out/${appdir}/images/hicolor" "$out/share/icons/hicolor"
