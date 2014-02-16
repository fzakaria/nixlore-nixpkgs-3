From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yelp: new package
Date: Sun, 16 Feb 2014 10:45:50 +0000
Message-ID: <1757.patch.da36d7d2207c@nixpkgs.nixlore.dev>
In-Reply-To: <1757@nixpkgs.nixlore.dev>
References: <1757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1757/commits/da36d7d2207cda0413deeee9af0f42c071dc6d60
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yelp is the help viewer in Gnome.

https://wiki.gnome.org/Apps/Yelp
---
 pkgs/desktops/gnome-3/core/yelp/default.nix | 43 +++++++++++++++++++++
 pkgs/desktops/gnome-3/default.nix           |  2 +
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/core/yelp/default.nix

diff --git a/pkgs/desktops/gnome-3/core/yelp/default.nix b/pkgs/desktops/gnome-3/core/yelp/default.nix
new file mode 100644
index 000000000000..b5f6600fb60d
--- /dev/null
+++ b/pkgs/desktops/gnome-3/core/yelp/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, intltool, fetchurl, webkitgtk, pkgconfig, gtk3, glib, file
+, bash, makeWrapper, itstool, libxml2, libxslt, gnome3, icu }:
+
+# TODO: icons and theme still does not work
+# use packaged gnome3.gnome_icon_theme_symbolic 
+
+stdenv.mkDerivation rec {
+  name = "yelp-3.10.1";
+
+  src = fetchurl {
+    url = "https://download.gnome.org/sources/yelp/3.10/${name}.tar.xz";
+    sha256 = "17736479b7d0b1128c7d6cb3073f2b09e4bbc82670731b2a0d3a3219a520f816";
+  };
+
+  configureFlags = [ "--disable-static" ];
+
+  doCheck = true;
+
+  propagatedUserEnvPkgs = [ gnome3.gnome_themes_standard ];
+
+  preConfigure = "substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file";
+
+  buildInputs = [ pkgconfig gtk3 glib webkitgtk intltool itstool libxml2 libxslt icu file
+                  gnome3.gsettings_desktop_schemas makeWrapper gnome3.yelp_xsl ];
+
+  installFlags = "gsettingsschemadir=\${out}/share/${name}/glib-2.0/schemas/";
+
+  postInstall = ''
+    wrapProgram "$out/bin/yelp" \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share:${gnome3.gnome_themes_standard}/share:${gnome3.gsettings_desktop_schemas}/share:$out/share:$out/share/${name}"
+  '';
+
+  preFixup = ''
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Apps/Yelp;
+    description = "Yelp is the help viewer in Gnome.";
+    maintainers = with maintainers; [ lethalman ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index 343f110aedcc..07e1a8bf841a 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -84,6 +84,8 @@ rec {
 
   vte = callPackage ./core/vte { };
 
+  yelp = callPackage ./core/yelp { };
+
   yelp_xsl = callPackage ./core/yelp-xsl { };
 
   zenity = callPackage ./core/zenity { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f1728b599f3..3be72edb2408 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9235,6 +9235,8 @@ let
 
   yate = callPackage ../applications/misc/yate { };
 
+  inherit (gnome3) yelp;
+
   qgis = callPackage ../applications/misc/qgis {};
 
   ykpers = callPackage ../applications/misc/ykpers {};
