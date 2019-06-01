From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filezilla: add wrapper to set necessary FZ_DATADIR
Date: Sat, 01 Jun 2019 03:05:32 +0000
Message-ID: <62340.patch.61940b89a564@nixpkgs.nixlore.dev>
In-Reply-To: <62340@nixpkgs.nixlore.dev>
References: <62340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62340/commits/61940b89a5646987e8b7a8fe7277ec7534c957b1
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filezilla fails to start currently, with the following message being
shown in a lone dialog before the program exits:

> Could not find the resource files for FileZilla, closing FileZilla.
> You can set the data directory of FileZilla using the '--datadir
> <custompath>' commandline option or by setting the FZ_DATADIR
> environment variable.

This commit adds a wrapper for the filezilla binary to set the
environment variable to the package root, which fixes the issue.
---
 pkgs/applications/networking/ftp/filezilla/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index 49ac1d26dda6..acddb31f19b1 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchurl, dbus, gnutls, wxGTK30, libidn, tinyxml, gettext
-, pkgconfig, xdg_utils, gtk2, sqlite, pugixml, libfilezilla, nettle }:
+, pkgconfig, xdg_utils, gtk2, sqlite, pugixml, libfilezilla, nettle
+, makeWrapper
+}:
 
 let version = "3.31.0"; in
 stdenv.mkDerivation {
@@ -17,7 +19,11 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
     dbus gnutls wxGTK30 libidn tinyxml gettext xdg_utils gtk2 sqlite
-    pugixml libfilezilla nettle ];
+    pugixml libfilezilla nettle makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/filezilla --set FZ_DATADIR $out
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://filezilla-project.org/;
