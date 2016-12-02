From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gopenvpn: updates according to comments
Date: Fri, 02 Dec 2016 14:11:11 +0000
Message-ID: <20859.patch.863e3ea4a05f@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859/commits/863e3ea4a05ff79f7b922eaf6a8f4228d7756da4
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-2/desktop/gopenvpn/default.nix      | 32 +++++++------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
index 27c3b0e70900..a16fe944ea33 100644
--- a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
@@ -2,9 +2,7 @@
   openssl, cyrus_sasl, gnonlin, sylpheed, gob2, gettext, intltool, libglade, polkit, autoconf, automake, expect,
   openvpn, makeWrapper, pkexecPath ? "/var/setuid-wrappers/pkexec" }:
 
-let
-  redirects = [ "/usr/bin/pkexec=${pkexecPath}" ];
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   rev = "2b9285f1ea2d11434b8ee8e10d937b2ea5285b63";
   version = "0.8";
   name = "gopenvpn-${version}";
@@ -20,12 +18,23 @@ in stdenv.mkDerivation rec {
   buildInputs = [ glib gtk2 dbus_glib gmime libnotify libgnome_keyring openssl cyrus_sasl gnonlin sylpheed gob2
                   gettext intltool libglade polkit pkgconfig autoconf automake expect openvpn makeWrapper ];
 
+  # disable the format hardening flags in order for the program to compile even though a potential vulnerability
+  # might be present in the form of a format string vulnerability. By failing to add this the program compilation
+  # will end with the following line:
+  #
+  #  > gopenvpn.c:978:10: error: format not a string literal and no format arguments [-Werror=format-security]
+  #
+  hardeningDisable = [ "format" ];
+
   patchPhase = ''
     # configure and remote extra "po/Makefile.in" in AC_CONFIG_FILES
     sed -i -e 's:AC_CONFIG_FILES(\[pixmaps/Makefile po/Makefile.in:AC_CONFIG_FILES(\[pixmaps/Makefile:g' configure.ac
     cat configure.ac | grep CONFIG_FILES
   '';
 
+  # configure with pkexec to be able to run openvpn as privileged user
+  configureFlags = ["--with-pkexec=${pkexecPath}/bin/pkexec"];
+
   preConfigure = ''
     # copy standard gettext infrastructure files into a source package
     autopoint -f
@@ -35,23 +44,6 @@ in stdenv.mkDerivation rec {
     autoreconf -vif
   '';
 
-  preBuild = ''
-    # add no warnings flag to the Makefile, otherwise the following error will occur during built time:
-    #
-    #  > gopenvpn.c:978:10: error: format not a string literal and no format arguments [-Werror=format-security]
-    #
-    # Note that this wasn't solved by adding the "-Wformat-nonliteral -Wno-format-security -Wno-error=format-security"
-    # flags
-    sed -i -e '/^CFLAGS =/ s/$/ -w/' src/Makefile
-  '';
-
-  installPhase = ''
-    make install
-    echo $out
-    find $out
-    wrapProgram $out/bin/gopenvpn --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects}
-  '';
-
   meta = with stdenv.lib; {
     description = "Graphical front-end for OpenVPN";
     homepage = "http://gopenvpn.sourceforge.net/";
