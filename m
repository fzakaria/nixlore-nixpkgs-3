From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseview,lxqt.pavucontrol-qt: use qt5.mkDerivation
Date: Thu, 25 Jul 2019 11:14:19 +0000
Message-ID: <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
In-Reply-To: <65366@nixpkgs.nixlore.dev>
References: <65366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65366/commits/92e3c785ce4a5fef5c20d5df8072900a8eeeebf3
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The apps currently do not start because of a missing QT_PLUGIN_PATH.
---
 pkgs/applications/science/electronics/pulseview/default.nix | 4 ++--
 pkgs/desktops/lxqt/pavucontrol-qt/default.nix               | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
index c91443bf64a5..a6dab02615f0 100644
--- a/pkgs/applications/science/electronics/pulseview/default.nix
+++ b/pkgs/applications/science/electronics/pulseview/default.nix
@@ -1,9 +1,9 @@
 { stdenv, fetchurl, pkgconfig, cmake, glib, boost, libsigrok
 , libsigrokdecode, libserialport, libzip, udev, libusb1, libftdi1, glibmm
-, pcre, librevisa, python3, qtbase, qtsvg
+, pcre, librevisa, python3, qt5, qtbase, qtsvg
 }:
 
-stdenv.mkDerivation rec {
+qt5.mkDerivation rec {
   name = "pulseview-0.4.1";
 
   src = fetchurl {
diff --git a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
index 00359e2ffede..a7add1f650f3 100644
--- a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
+++ b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, cmake, pkgconfig, lxqt, libpulseaudio,
-  pcre, qtbase, qttools, qtx11extras }:
+  pcre, qt5, qtbase, qttools, qtx11extras }:
 
-stdenv.mkDerivation rec {
+qt5.mkDerivation rec {
   pname = "pavucontrol-qt";
   version = "0.14.1";
 
