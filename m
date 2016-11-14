From: "dyrnade" <gurescicem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d binding for gtk
Date: Mon, 14 Nov 2016 12:42:46 +0000
Message-ID: <20411.patch.bd39c3b6ed53@nixpkgs.nixlore.dev>
In-Reply-To: <20411@nixpkgs.nixlore.dev>
References: <20411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20411/commits/bd39c3b6ed53cc1a0ea82b4cf3eb7a242ea31344
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtkd/default.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/gtkd/default.nix

diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
new file mode 100644
index 000000000000..352a1c9205c1
--- /dev/null
+++ b/pkgs/development/libraries/gtkd/default.nix
@@ -0,0 +1,39 @@
+{stdenv, fetchurl, fetchFromGitHub, dmd, pango, atk,  gdk_pixbuf, gnome3, gstreamer, gtk3, glibc , pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "gtkd";
+  version = "3.3.1";
+  buildInputs = [ dmd pango atk  gdk_pixbuf gstreamer gtk3 gnome3.gtksourceview glibc pkgconfig ];
+
+   src = fetchFromGitHub {
+     owner = "gtkd-developers";
+     repo = "GtkD";
+     rev = "v${version}";
+     md5 = "1a6bb6fa3763d67e200dd269eb264f3b";
+   };
+
+  preConfigure = ''cd ${src}'';
+
+  makeFlags = ''
+    "PREFIX=$out/usr"
+
+    "DESTDIR="${src}/"
+  '';
+
+  buildPhase = ''
+    mkdir -p $out/usr
+    mkdir -p $out/lib
+    make DC='ldconfig' all
+  '';
+
+  installPhase = ''
+    make ${makeFlags} install \
+    install-vte install-shared install-shared-vte
+  '';
+
+  meta = {
+    description = ''D bindings for GTK+ and related libraries'';
+    license = stdenv.lib.licenses.lgpl2 ;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
