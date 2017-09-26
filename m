From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epsxe: nitpicks
Date: Tue, 26 Sep 2017 14:43:16 +0000
Message-ID: <29810.patch.78b0ec98cd6c@nixpkgs.nixlore.dev>
In-Reply-To: <29810@nixpkgs.nixlore.dev>
References: <29810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29810/commits/78b0ec98cd6c67e237f1d0f5da548bd2303bd772
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/epsxe/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/emulators/epsxe/default.nix b/pkgs/misc/emulators/epsxe/default.nix
index 075719f1dbc4..1d49dee55896 100644
--- a/pkgs/misc/emulators/epsxe/default.nix
+++ b/pkgs/misc/emulators/epsxe/default.nix
@@ -1,12 +1,14 @@
 { stdenv, fetchurl, alsaLib, curl, gdk_pixbuf, gcc, glib, gtk3,
   libX11, openssl, ncurses5, SDL, SDL_ttf, unzip, zlib, wrapGAppsHook }:
 
+with stdenv.lib;
+
 stdenv.mkDerivation rec {
   name = "epsxe-${version}";
   version = "2.0.5";
 
   src = with stdenv.lib; let
-    version2 = concatStrings (splitString "." version);  
+    version2 = concatStrings (splitString "." version);
     platform = "linux" + (optionalString stdenv.is64bit "_x64");
   in fetchurl {
     url = "http://www.epsxe.com/files/ePSXe${version2}${platform}.zip";
@@ -34,17 +36,16 @@ stdenv.mkDerivation rec {
   ];
 
   dontStrip = true;
-  
+
   installPhase = ''
-    mv epsxe_* epsxe || true
-    install -Dt $out/bin epsxe
+    install -D epsxe${optionalString stdenv.is64bit "_x64"} $out/bin/epsxe
     patchelf \
       --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
-      --set-rpath ${stdenv.lib.makeLibraryPath buildInputs} \
+      --set-rpath ${makeLibraryPath buildInputs} \
       $out/bin/epsxe
   '';
 
-  meta = with stdenv.lib; {
+  meta = {
     homepage = http://epsxe.com/;
     description = "Enhanced PSX (PlayStation 1) emulator";
     license = licenses.unfree;
