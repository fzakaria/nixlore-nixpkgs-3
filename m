From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] VirtualBox: 5.1.14 -> 5.1.16
Date: Fri, 10 Mar 2017 04:23:47 +0000
Message-ID: <23687.patch.fe70826fc9cb@nixpkgs.nixlore.dev>
In-Reply-To: <23687@nixpkgs.nixlore.dev>
References: <23687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23687/commits/fe70826fc9cbcd7e98c9f3375b1b9a32e1a642ca
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update source version, extension pack (Thanks @batchp!)
and guest additions

Also, add gsettings schemas to load file dialogs
(qt5 runtime dependency)
---
 .../virtualization/virtualbox/default.nix     | 28 ++++++++++++-------
 .../virtualbox/guest-additions/default.nix    |  2 +-
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 14121660fa85..8f18d086df96 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, lib, iasl, dev86, pam, libxslt, libxml2, libX11, xproto, libXext
-, libXcursor, libXmu, qt5, libIDL, SDL, libcap, zlib, libpng, glib, lvm2
+, libXcursor, libXmu, qt5, gsettings_desktop_schemas
+, libIDL, SDL, libcap, zlib, libpng, glib, lvm2
 , libXrandr, libXinerama
 , which, alsaLib, curl, libvpx, gawk, nettools, dbus
 , xorriso, makeself, perl, pkgconfig
@@ -18,15 +19,15 @@ let
   python = python2;
   buildType = "release";
 
-  extpack = "baddb7cc49224ecc1147f82d77fce2685ac39941ac9b0aac83c270dd6570ea85";
-  extpackRev = 112924;
-  main = "8267bb026717c6e55237eb798210767d9c703cfcdf01224d9bc26f7dac9f228a";
-  version = "5.1.14";
+  extpackHash = "02f73xxx8vk7g2ym26h6x9id088kff1256y9jbhmn0dz2qb72f58";
+  extpackRev = 113841;
+  main = "19wi4a5m5wvrxjkhmg14mgv0373adjpc6ln3h5wkrggkf8qiq1vq";
+  version = "5.1.16";
 
   # See https://github.com/NixOS/nixpkgs/issues/672 for details
   extensionPack = requireFile rec {
     name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${toString extpackRev}.vbox-extpack";
-    sha256 = extpack;
+    sha256 = extpackHash;
     message = ''
       In order to use the extension pack, you need to comply with the VirtualBox Personal Use
       and Evaluation License (PUEL) available at:
@@ -58,7 +59,7 @@ in stdenv.mkDerivation {
     ++ optional pythonBindings python # Python is needed even when not building bindings
     ++ optional pulseSupport libpulseaudio
     ++ optionals (headless) [ libXrandr ]
-    ++ optionals (!headless) [ qt5.qtbase qt5.qtx11extras libXinerama SDL ];
+    ++ optionals (!headless) [ qt5.qtbase qt5.qtx11extras gsettings_desktop_schemas libXinerama SDL ];
 
   hardeningDisable = [ "fortify" "pic" "stackprotector" ];
 
@@ -188,9 +189,16 @@ in stdenv.mkDerivation {
   passthru = { inherit version; /* for guest additions */ };
 
   meta = {
-    description = "PC emulator";
+    description = "A general-purpose full virtualizer for x86/x64 machines";
+    longDescription = ''
+      VirtualBox is a powerful x86 and AMD64/Intel64 virtualization product for
+      enterprise as well as home use. Not only is VirtualBox an extremely feature
+      rich, high performance product for enterprise customers, it is also the only
+      professional solution that is freely available as Open Source Software.
+    '';
     homepage = http://www.virtualbox.org/;
-    maintainers = [ lib.maintainers.sander ];
-    platforms = lib.platforms.linux;
+    license = with licenses; gpl2;
+    maintainers = with maintainers; [ AndersonTorres sander ];
+    platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 6e58d42a1cb5..186146275104 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://download.virtualbox.org/virtualbox/${version}/VBoxGuestAdditions_${version}.iso";
-    sha256 = "1b206b76050dccd3ed979307230f9ddea79551e1c0aba93faee77416733cdc8a";
+    sha256 = "1ayg524ghqz49xk9d7d4xzxl11w4hssjrcy9pmnksa7nslqpwcia";
   };
 
   KERN_DIR = "${kernel.dev}/lib/modules/*/build";
