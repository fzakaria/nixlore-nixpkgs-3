From: "Ryan Casey" <ryepdx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] Mist derivation now runs, but Mist itself complains about a missing library: libpangocairo.
Date: Thu, 11 Aug 2016 19:33:05 +0000
Message-ID: <17670.patch.5fabdc174870@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/5fabdc17487032b36a7ebd11a4d4e8fa347ad262
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                         |  2 ++
 pkgs/applications/altcoins/mist-browser.nix | 18 +++++++++---------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index b9fd905dd54d..fae021a10174 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -114,6 +114,7 @@
   doublec = "Chris Double <chris.double@double.co.nz>";
   drets = "Dmytro Rets <dmitryrets@gmail.com>";
   drewkett = "Andrew Burkett <burkett.andrew@gmail.com>";
+  dvc = "David Craven <david@craven.ch>";
   ebzzry = "Rommel Martinez <ebzzry@gmail.com>";
   ederoyd46 = "Matthew Brown <matt@ederoyd.co.uk>";
   eduarrrd = "Eduard Bachmakov <e.bachmakov@gmail.com>";
@@ -353,6 +354,7 @@
   ryanartecona = "Ryan Artecona <ryanartecona@gmail.com>";
   ryantm = "Ryan Mulligan <ryan@ryantm.com>";
   rycee = "Robert Helgesson <robert@rycee.net>";
+  ryepdx = "Ryan Casey <ryepdx@gmail.com>";
   ryneeverett = "Ryne Everett <ryneeverett@gmail.com>";
   samuelrivas = "Samuel Rivas <samuelrivas@gmail.com>";
   sander = "Sander van der Burg <s.vanderburg@tudelft.nl>";
diff --git a/pkgs/applications/altcoins/mist-browser.nix b/pkgs/applications/altcoins/mist-browser.nix
index d2fed6533bb8..44cdc49fd8f2 100644
--- a/pkgs/applications/altcoins/mist-browser.nix
+++ b/pkgs/applications/altcoins/mist-browser.nix
@@ -1,4 +1,4 @@
-{ pkgs, stdenv, fetchurl, unzip, buildEnv, makeWrapper, makeDesktopItem, geth }:
+{ pkgs, stdenv, fetchurl, unzip, buildEnv, makeWrapper, makeDesktopItem, go-ethereum }:
 
 let
   mistEnv = buildEnv {
@@ -6,7 +6,7 @@ let
       paths = with pkgs; [
         stdenv.cc.cc glib dbus gtk atk pango freetype
         fontconfig gdk_pixbuf cairo cups expat alsaLib
-        nspr gnome.GConf nss libnotify libcap geth systemd
+        nspr gnome.GConf nss libnotify libcap go-ethereum systemd
         xorg.libXrender xorg.libX11 xorg.libXext xorg.libXdamage
         xorg.libXtst xorg.libXcomposite xorg.libXi xorg.libXfixes
         xorg.libXrandr xorg.libXcursor
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   icon = fetchurl {
     url = "https://raw.githubusercontent.com/ethereum/mist/master/icons/wallet/icon.png";
-    sha256 = "127yznh6f35wxcgbrkk5kim6py284z34rm0mb08qk0ff0akjk77z";
+    sha256 = "0flyrzy43vxn1gp5qpaiyvhsac588sqgnlpqd13gdr2pay3l5xaz";
   };
 
   phases = [ "unpackPhase" "installPhase" ];
@@ -38,16 +38,16 @@ stdenv.mkDerivation rec {
     unzip "$src"
     mv "$PWD/${_name}" "$out"
     rm "$out/resources/node/geth/geth"
-    ln -s "${geth}/bin/geth" "$out/resources/node/geth/geth"
+    ln -s "${go-ethereum}/bin/geth" "$out/resources/node/geth/geth"
 
-    chmod +x "$out/Ethereum-Wallet"
+    chmod +x "$out/Mist"
     chmod +x "$out/libnode.so"
 
     patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      "$out/Ethereum-Wallet"
+      "$out/Mist"
 
     mkdir "$out/bin"
-    ln -s "$out/Ethereum-Wallet" "$out/bin/mist"
+    ln -s "$out/Mist" "$out/bin/mist"
 
     wrapProgram $out/bin/mist \
       --prefix "LD_LIBRARY_PATH" : "${mistEnv}/lib:${mistEnv}/lib64"
@@ -67,9 +67,9 @@ stdenv.mkDerivation rec {
   };
 
   meta = with stdenv.lib; {
-    description = "Ethereum wallet";
+    description = "Ethereum browser and wallet";
     homepage = "https://ethereum.org/";
-    maintainers = with maintainers; [ dvc ];
+    maintainers = with maintainers; [ dvc ryepdx ];
     license = licenses.gpl3;
     platforms = platforms.linux;
   };
