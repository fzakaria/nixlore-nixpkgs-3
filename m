From: "Ryan Casey" <ryepdx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Bump mist-browser version.
Date: Thu, 11 Aug 2016 19:33:08 +0000
Message-ID: <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/1852627e174c8b724f837a715cf29bcd1c2c4b46
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/mist-browser.nix | 33 +++++++++++----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/altcoins/mist-browser.nix b/pkgs/applications/altcoins/mist-browser.nix
index a30b527e0bfb..10e542f7dd87 100644
--- a/pkgs/applications/altcoins/mist-browser.nix
+++ b/pkgs/applications/altcoins/mist-browser.nix
@@ -1,6 +1,6 @@
-{ pkgs, stdenv, alsaLib, atk, cairo, cups, dbus, expat, fetchurl, fontconfig,
-freetype, gdk_pixbuf, gnome, glib, gtk, go-ethereum, libcap, libnotify, libudev,
-nspr, nss, unzip, buildEnv, makeDesktopItem, makeWrapper,
+{ pkgs, stdenv, alsaLib, atk, cairo, cups, dbus, dpkg, expat, fetchurl,
+fontconfig, freetype, gdk_pixbuf, gnome, glib, gtk, go-ethereum, libcap,
+libnotify, libudev, nspr, nss, unzip, buildEnv, makeDesktopItem, makeWrapper,
 pango, patchelf, systemd, xorg}:
 
 let
@@ -12,18 +12,18 @@ let
         xorg.libXtst xorg.libXcomposite xorg.libXi xorg.libXfixes
         xorg.libXrandr xorg.libXcursor xorg.libXScrnSaver
       ];
-in
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "mist-browser-${version}";
-  version = "0.8.2";
+  version = "0.8.3";
 
-  platform = "linux64";
+  is64Bit = (stdenv.system == "x86_64-linux");
+  platform = (if is64Bit then "linux64" else "linux32");
   _name = "Mist-${platform}-${_version}";
   _version = builtins.replaceStrings ["."] ["-"] version;
 
   src = fetchurl {
-    url = "https://github.com/ethereum/mist/releases/download/${version}/${_name}.zip";
-    sha256 = "3a222dd76a3b9b8f5f768cae7e57258fc07cff138e95c9c566687b8547275fea";
+    url = "https://github.com/ethereum/mist/releases/download/v${version}/${_name}.deb";
+    sha256 = "0kyszkjqhas74gazr80y853z2nycn6fh2mysn5pplpqkhmpz3yl8";
   };
 
   icon = fetchurl {
@@ -32,16 +32,19 @@ stdenv.mkDerivation rec {
   };
 
   phases = [ "unpackPhase" "installPhase" ];
-  buildInputs = [ patchelf unzip makeWrapper ];
+  buildInputs = [ dpkg makeWrapper patchelf ];
 
-  #binPath = makeBinPath deps;
   libpath = stdenv.lib.makeLibraryPath deps;
 
+  unpackPhase = "dpkg -x ${src} ./";
+
+  gethPath = if is64Bit then "nodes/geth/linux-x64/geth"
+             else "nodes/geth/geth";
+
   installPhase = ''
-    unzip "$src"
-    mv "$PWD/${_name}" "$out"
-    rm "$out/resources/node/geth/geth"
-    ln -s "${go-ethereum}/bin/geth" "$out/resources/node/geth/geth"
+    mv "$PWD/opt/Mist" "$out"
+    rm "$out/${gethPath}"
+    ln -s "${go-ethereum}/bin/geth" "$out/${gethPath}"
 
     chmod +x "$out/Mist"
     chmod +x "$out/libnode.so"
