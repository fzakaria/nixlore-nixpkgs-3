From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gopenvpn: init at 0.8
Date: Fri, 02 Dec 2016 14:11:10 +0000
Message-ID: <20859.patch.2e32025f7b6f@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859/commits/2e32025f7b6f6de8a1e2d74d361a11493dd92812
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../gnome-2/desktop/gopenvpn/default.nix      | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 2a3b10905539..b56dce798201 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -141,6 +141,7 @@
   ehmry = "Emery Hemingway <emery@vfemail.net>";
   eikek = "Eike Kettner <eike.kettner@posteo.de>";
   elasticdog = "Aaron Bull Schaefer <aaron@elasticdog.com>";
+  eleanor = "Dejan Lukan <dejan@proteansec.com>";
   elitak = "Eric Litak <elitak@gmail.com>";
   ellis = "Ellis Whitehead <nixos@ellisw.net>";
   epitrochoid = "Mabry Cervin <mpcervin@uncg.edu>";
diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
new file mode 100644
index 000000000000..27c3b0e70900
--- /dev/null
+++ b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, glib, gtk2, gnome2, dbus_glib, gmime, libnotify, libgnome_keyring,
+  openssl, cyrus_sasl, gnonlin, sylpheed, gob2, gettext, intltool, libglade, polkit, autoconf, automake, expect,
+  openvpn, makeWrapper, pkexecPath ? "/var/setuid-wrappers/pkexec" }:
+
+let
+  redirects = [ "/usr/bin/pkexec=${pkexecPath}" ];
+in stdenv.mkDerivation rec {
+  rev = "2b9285f1ea2d11434b8ee8e10d937b2ea5285b63";
+  version = "0.8";
+  name = "gopenvpn-${version}";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "proteansec";
+    repo = "gopenvpn";
+    sha256 = "0pkdravr5wm7phdr2rd1rx1ry4dpwkrf0hv7wi99n4ywsl5jqwq8";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ glib gtk2 dbus_glib gmime libnotify libgnome_keyring openssl cyrus_sasl gnonlin sylpheed gob2
+                  gettext intltool libglade polkit pkgconfig autoconf automake expect openvpn makeWrapper ];
+
+  patchPhase = ''
+    # configure and remote extra "po/Makefile.in" in AC_CONFIG_FILES
+    sed -i -e 's:AC_CONFIG_FILES(\[pixmaps/Makefile po/Makefile.in:AC_CONFIG_FILES(\[pixmaps/Makefile:g' configure.ac
+    cat configure.ac | grep CONFIG_FILES
+  '';
+
+  preConfigure = ''
+    # copy standard gettext infrastructure files into a source package
+    autopoint -f
+    expect -c "spawn gettextize -f; expect -re \"Press Return to acknowledge the previous\""
+
+    # updating configuration files not required anymore due to autoreconfHook
+    autoreconf -vif
+  '';
+
+  preBuild = ''
+    # add no warnings flag to the Makefile, otherwise the following error will occur during built time:
+    #
+    #  > gopenvpn.c:978:10: error: format not a string literal and no format arguments [-Werror=format-security]
+    #
+    # Note that this wasn't solved by adding the "-Wformat-nonliteral -Wno-format-security -Wno-error=format-security"
+    # flags
+    sed -i -e '/^CFLAGS =/ s/$/ -w/' src/Makefile
+  '';
+
+  installPhase = ''
+    make install
+    echo $out
+    find $out
+    wrapProgram $out/bin/gopenvpn --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Graphical front-end for OpenVPN";
+    homepage = "http://gopenvpn.sourceforge.net/";
+    license = "GPL";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.eleanor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84923c566426..b103aa9e26e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12950,6 +12950,10 @@ in
 
   goldendict = qt55.callPackage ../applications/misc/goldendict { };
 
+  gopenvpn = callPackage ../desktops/gnome-2/desktop/gopenvpn {
+    inherit (gnome2) libglade;
+  };
+
   inherit (ocamlPackages) google-drive-ocamlfuse;
 
   google-musicmanager = callPackage ../applications/audio/google-musicmanager { };
