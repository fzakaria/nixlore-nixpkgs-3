From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] gnome-terminator: add missing dependencies (for extra features)
Date: Mon, 17 Feb 2014 17:54:35 +0000
Message-ID: <1765.patch.0fa9dca3624e@nixpkgs.nixlore.dev>
In-Reply-To: <1765@nixpkgs.nixlore.dev>
References: <1765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1765/commits/0fa9dca3624e6971babf57a00a284e50b8fe31ce
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 'keybinder' and 'python-notify' as dependencies. Fixes this:

  $ terminator
  [...]
  Warning: python-keybinder is not installed. This means the hide_window shortcut will be unavailable
  [...]
  ActivityWatch plugin unavailable: please install python-notify
---
 pkgs/applications/misc/gnome_terminator/default.nix | 8 ++++++--
 pkgs/top-level/all-packages.nix                     | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gnome_terminator/default.nix b/pkgs/applications/misc/gnome_terminator/default.nix
index c9c53430bb50..71d8bbfd8e7e 100644
--- a/pkgs/applications/misc/gnome_terminator/default.nix
+++ b/pkgs/applications/misc/gnome_terminator/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, python, pygtk, vte, gettext, intltool, makeWrapper }:
+{ stdenv, fetchurl, python, pygtk, notify, keybinder, vte, gettext, intltool
+, makeWrapper
+}:
 
 stdenv.mkDerivation rec {
   name = "gnome-terminator-${version}";
@@ -9,7 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "1xykpx10g2zssx0ss6351ca6vmmma7zwxxhjz0fg28ps4dq88cci";
   };
   
-  buildInputs = [ python pygtk vte gettext intltool makeWrapper ];
+  buildInputs = [
+    python pygtk notify keybinder vte gettext intltool makeWrapper
+  ];
 
   installPhase = ''
     python setup.py --without-icon-cache install --prefix="$out"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03c313b21b6b..d20cee5501fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8109,6 +8109,7 @@ let
 
   gnome_terminator = callPackage ../applications/misc/gnome_terminator {
     vte = gnome.vte.override { pythonSupport = true; };
+    inherit (pythonPackages) notify;
   };
 
   googleearth = callPackage_i686 ../applications/misc/googleearth { };
