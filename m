From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/73] chore: add missing deps
Date: Tue, 26 Nov 2019 03:11:14 +0000
Message-ID: <74242.patch.01332cafabcc@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/01332cafabccf0159f589f4ff282dfcb2ca11e49
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-common/default.nix      |  4 +-
 .../cinnamon/cinnamon-screensaver/default.nix | 39 +++++++++++++++++--
 2 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 63ff96485776..a8f5a425a362 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -24,7 +24,8 @@
   wrapGAppsHook,
   libxml2,
   gnome2,
-  python3 }:
+  python3,
+  keybinder3 }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-common";
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     pkgconfig
     polkit
     libxml2
+    keybinder3
   ];
   nativeBuildInputs = [
     autoreconfHook
diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index 79ab47c119c8..20211af215f5 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -1,5 +1,31 @@
-{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, glib, gettext, cinnamon-desktop, intltool, libxslt, gtk3, libnotify,
-libxkbfile, cinnamon-menus, dbus-glib, libgnomekbd, libxklavier, networkmanager, libwacom, gnome3, libtool, wrapGAppsHook, tzdata, glibc, gobject-introspection, python3, pam }:
+{ stdenv,
+  fetchFromGitHub,
+  pkgconfig,
+  autoreconfHook,
+  glib,
+  gettext,
+  cinnamon-desktop,
+  intltool,
+  libxslt,
+  gtk3,
+  libnotify,
+  libxkbfile,
+  cinnamon-menus,
+  dbus-glib,
+  libgnomekbd,
+  libxklavier,
+  networkmanager,
+  libwacom,
+  gnome3,
+  libtool,
+  wrapGAppsHook,
+  tzdata,
+  glibc,
+  gobject-introspection,
+  python3,
+  pam,
+  accountsservice,
+  cairo }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-screensaver";
@@ -12,7 +38,14 @@ stdenv.mkDerivation rec {
     sha256 = "03v41wk1gmgmyl31j7a3pav52gfv2faibj1jnpj3ycwcv4cch5w5";
   };
 
- buildInputs = [ glib (python3.withPackages (pp: with pp; [ pygobject3 setproctitle xapp ])) gtk3 pam ];
+ buildInputs = [
+  glib
+  (python3.withPackages (pp: with pp; [ pygobject3 setproctitle xapp pycairo ]))
+  gtk3
+  pam
+  accountsservice
+  cairo
+];
 
  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0"; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
 
