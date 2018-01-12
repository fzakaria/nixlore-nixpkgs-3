From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] digitalbitbox: use libsForQt5.callPackage
Date: Fri, 12 Jan 2018 15:04:48 +0000
Message-ID: <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
In-Reply-To: <33787@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787/commits/bcba3752f36568e89b3eb883b60e461a5f764ec4
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/digitalbitbox/default.nix            | 66 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 35 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
index 34819a33d75d..fbd9d47633a1 100644
--- a/pkgs/applications/misc/digitalbitbox/default.nix
+++ b/pkgs/applications/misc/digitalbitbox/default.nix
@@ -1,25 +1,26 @@
-{
-  stdenv,
-  autoreconfHook,
-  curl,
-  fetchFromGitHub,
-  gcc5,
-  git,
-  libevent,
-  libtool,
-  libqrencode,
-  libudev,
-  libusb,
-  makeWrapper,
-  pkgconfig,
-  qt59,
-  udevRule51 ? ''
-    SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
-  '',
-  udevRule52 ? ''
-    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
-  '',
-  writeText,
+{ stdenv
+, autoreconfHook
+, curl
+, fetchFromGitHub
+, git
+, libevent
+, libtool
+, libqrencode
+, libudev
+, libusb
+, makeWrapper
+, pkgconfig
+, qtbase
+, qttools
+, qtwebsockets
+, qtmultimedia
+, udevRule51 ? ''
+,   SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
+, ''
+, udevRule52 ? ''
+,   KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
+, ''
+, writeText
 }:
 
 # Enabling the digitalbitbox program
@@ -43,8 +44,6 @@
 
 # See https://digitalbitbox.com/start_linux for more information.
 let
-  gcc = gcc5;
-  qt = qt59;
   copyUdevRuleToOutput = name: rule:
     "cp ${writeText name rule} $out/etc/udev/rules.d/${name}";
 in stdenv.mkDerivation rec {
@@ -61,10 +60,10 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = with stdenv.lib; [
     autoreconfHook
     curl
-    gcc
     git
     makeWrapper
     pkgconfig
+    qttools
   ];
 
   buildInputs = with stdenv.lib; [
@@ -73,15 +72,18 @@ in stdenv.mkDerivation rec {
     libudev
     libusb
     libqrencode
-    qt.full
+
+    qtbase
+    qtwebsockets
+    qtmultimedia
   ];
 
-  LUPDATE="${qt.qttools.dev}/bin/lupdate";
-  LRELEASE="${qt.qttools.dev}/bin/lrelease";
-  MOC="${qt.qtbase.dev}/bin/moc";
-  QTDIR="${qt.qtbase.dev}";
-  RCC="${qt.qtbase.dev}/bin/rcc";
-  UIC="${qt.qtbase.dev}/bin/uic";
+  LUPDATE="${qttools.dev}/bin/lupdate";
+  LRELEASE="${qttools.dev}/bin/lrelease";
+  MOC="${qtbase.dev}/bin/moc";
+  QTDIR="${qtbase.dev}";
+  RCC="${qtbase.dev}/bin/rcc";
+  UIC="${qtbase.dev}/bin/uic";
 
   configureFlags = [
     "--enable-libusb"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5dcb5246224a..46f682e89dc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -121,7 +121,7 @@ with pkgs;
 
   dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
 
-  digitalbitbox = callPackage ../applications/misc/digitalbitbox { };
+  digitalbitbox = libsForQt5.callPackage ../applications/misc/digitalbitbox { };
 
   # go 1.9 pin until https://github.com/moby/moby/pull/35739
   dockerTools = callPackage ../build-support/docker { go = go_1_9; };
