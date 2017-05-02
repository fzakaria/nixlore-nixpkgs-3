From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxpanel: init at 0.9.3
Date: Tue, 02 May 2017 02:00:21 +0000
Message-ID: <25421.patch.1141edcf9bbc@nixpkgs.nixlore.dev>
In-Reply-To: <25421@nixpkgs.nixlore.dev>
References: <25421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25421/commits/1141edcf9bbca2d5990d2f9a0a4f49164d2779a3
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/core/lxpanel/default.nix | 25 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 ++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/desktops/lxde/core/lxpanel/default.nix

diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
new file mode 100644
index 000000000000..ae4bfbbd4cb0
--- /dev/null
+++ b/pkgs/desktops/lxde/core/lxpanel/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl,
+  pkgconfig, gettext, m4, intltool, libxmlxx,
+  keybinder, gtk2, libX11, libfm, libwnck, libXmu, libXpm, cairo, gdk_pixbuf, menu-cache, lxmenu-data, wirelesstools,
+  supportAlsa ? false, alsaLib}:
+
+stdenv.mkDerivation rec {
+  name = "lxpanel-0.9.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/lxde/${name}.tar.xz";
+    sha256 = "1ccgv7jgl3y865cpb6w7baaz7468fxncm83bqxlwyni5bwhglb1l";
+  };
+
+  nativeBuildInputs = [ pkgconfig gettext m4 intltool libxmlxx ];
+  buildInputs = [ keybinder gtk2 libX11 libfm libwnck libXmu libXpm cairo gdk_pixbuf menu-cache lxmenu-data m4 wirelesstools ]
+    ++ stdenv.lib.optional supportAlsa alsaLib;
+
+  meta = {
+    description = "Lightweight X11 desktop panel for LXDE";
+    homepage = "http://lxde.org/";
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.ryneeverett ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a3c72c79cce..8b4b9cda5f6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5912,6 +5912,10 @@ with pkgs;
 
   lxmenu-data = callPackage ../desktops/lxde/core/lxmenu-data.nix { };
 
+  lxpanel = callPackage ../desktops/lxde/core/lxpanel {
+    gtk2 = gtk2-x11;
+  };
+
   kona = callPackage ../development/interpreters/kona {};
 
   lolcode = callPackage ../development/interpreters/lolcode { };
