From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gopenvpn: remove expect hack and unneeded dependencies
Date: Fri, 02 Dec 2016 14:11:12 +0000
Message-ID: <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859/commits/74016fad53b4816ce38129508ce2664cf8125954
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-2/desktop/gopenvpn/default.nix      | 21 +++++--------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
index a16fe944ea33..328842af4da0 100644
--- a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, glib, gtk2, gnome2, dbus_glib, gmime, libnotify, libgnome_keyring,
-  openssl, cyrus_sasl, gnonlin, sylpheed, gob2, gettext, intltool, libglade, polkit, autoconf, automake, expect,
-  openvpn, makeWrapper, pkexecPath ? "/var/setuid-wrappers/pkexec" }:
+{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, automake111x, glib, gtk2, gnome2, dbus_glib, gmime,
+  libnotify, libgnome_keyring, libglade, polkit, openvpn, pkexecPath ? "/var/setuid-wrappers/pkexec" }:
 
 stdenv.mkDerivation rec {
   rev = "2b9285f1ea2d11434b8ee8e10d937b2ea5285b63";
@@ -14,9 +13,8 @@ stdenv.mkDerivation rec {
     sha256 = "0pkdravr5wm7phdr2rd1rx1ry4dpwkrf0hv7wi99n4ywsl5jqwq8";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ glib gtk2 dbus_glib gmime libnotify libgnome_keyring openssl cyrus_sasl gnonlin sylpheed gob2
-                  gettext intltool libglade polkit pkgconfig autoconf automake expect openvpn makeWrapper ];
+  buildInputs = [ glib gtk2 dbus_glib gmime libnotify libgnome_keyring pkgconfig automake111x autoreconfHook
+                  libglade polkit openvpn ];
 
   # disable the format hardening flags in order for the program to compile even though a potential vulnerability
   # might be present in the form of a format string vulnerability. By failing to add this the program compilation
@@ -33,16 +31,7 @@ stdenv.mkDerivation rec {
   '';
 
   # configure with pkexec to be able to run openvpn as privileged user
-  configureFlags = ["--with-pkexec=${pkexecPath}/bin/pkexec"];
-
-  preConfigure = ''
-    # copy standard gettext infrastructure files into a source package
-    autopoint -f
-    expect -c "spawn gettextize -f; expect -re \"Press Return to acknowledge the previous\""
-
-    # updating configuration files not required anymore due to autoreconfHook
-    autoreconf -vif
-  '';
+  configureFlags = ["--with-pkexec=${pkexecPath}"];
 
   meta = with stdenv.lib; {
     description = "Graphical front-end for OpenVPN";
