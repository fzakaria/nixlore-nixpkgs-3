From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dropbox: add libGL fallback to LD_LIBRARY_PATH
Date: Sat, 19 Dec 2015 17:03:36 +0000
Message-ID: <11835.patch.a6a85b82b43f@nixpkgs.nixlore.dev>
In-Reply-To: <11835@nixpkgs.nixlore.dev>
References: <11835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11835/commits/a6a85b82b43fa0972b7b02ff07176bfb455a0f6c
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes pyqt for cases where libGL is not on LD_LIBRARY_PATH, e.g. with
plain nixpkgs. fixes #11728
---
 pkgs/applications/networking/dropbox/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 6b3034424f5b..94e2fd2fb828 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, makeDesktopItem, makeWrapper, patchelf
 , dbus_libs, gcc, glib, libdrm, libffi, libICE, libSM
 , libX11, libXmu, ncurses, popt, qt5, zlib
-, qtbase, qtdeclarative, qtwebkit
+, qtbase, qtdeclarative, qtwebkit, mesa_noglu
 }:
 
 # this package contains the daemon version of dropbox
@@ -103,8 +103,10 @@ in stdenv.mkDerivation {
     mkdir -p "$out/bin"
     RPATH="${ldpath}:$out/${appdir}"
     makeWrapper "$out/${appdir}/dropbox" "$out/bin/dropbox" \
-      --prefix LD_LIBRARY_PATH : "$RPATH"
+      --prefix LD_LIBRARY_PATH : "$RPATH" \
+      --suffix LD_LIBRARY_PATH : "${mesa_noglu}/lib"
   '';
+  ## FIXME: should libGL be on RPATH of qt, instead of being wrapped here?
 
   fixupPhase = ''
     INTERP=$(cat $NIX_CC/nix-support/dynamic-linker)
