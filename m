From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gthumb: init at 3.4.3
Date: Thu, 18 Aug 2016 18:28:29 +0000
Message-ID: <17826.patch.572edd59c77d@nixpkgs.nixlore.dev>
In-Reply-To: <17826@nixpkgs.nixlore.dev>
References: <17826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17826/commits/572edd59c77dab9a71434145b270d6e468b14d60
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gthumb/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/graphics/gthumb/default.nix

diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
new file mode 100644
index 000000000000..76086b87eb2b
--- /dev/null
+++ b/pkgs/applications/graphics/gthumb/default.nix
@@ -0,0 +1,31 @@
+{ stdenv,  fetchurl, gnome3, itstool, libxml2, pkgconfig, intltool,
+  exiv2, libjpeg, libtiff, gstreamer, libraw, libsoup, libsecret,
+  libchamplain, librsvg, libwebp, json_glib, webkit, lcms2, bison,
+  flex, wrapGAppsHook }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "gthumb";
+  version = "${major}.3";
+  major = "3.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${major}/${name}.tar.xz";
+    sha256 = "0pc2xl6kwhi5l3d0dj6nzdcj2vpihs7y1s3l1hwir8zy7cpx23y1";
+  };
+
+  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
+
+  buildInputs = with gnome3;
+    [ itstool libxml2 intltool glib gtk gsettings_desktop_schemas dconf
+      exiv2 libjpeg libtiff gstreamer libraw libsoup libsecret libchamplain
+      librsvg libwebp json_glib webkit lcms2 bison flex ];
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Apps/gthumb;
+    description = "Image browser and viewer for GNOME";
+    platforms = platforms.linux;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.mimadrid ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cbce62a5809..68a1c7181d18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13083,6 +13083,8 @@ in
 
   gsimplecal = callPackage ../applications/misc/gsimplecal { };
 
+  gthumb = callPackage ../applications/graphics/gthumb { };
+
   gtimelog = pythonPackages.gtimelog;
 
   inherit (gnome3) gucharmap;
