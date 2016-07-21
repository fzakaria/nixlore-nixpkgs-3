From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhythmbox: init at 3.2.1
Date: Thu, 21 Jul 2016 17:09:02 +0000
Message-ID: <17153.patch.c9c311862094@nixpkgs.nixlore.dev>
In-Reply-To: <17153@nixpkgs.nixlore.dev>
References: <17153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17153/commits/c9c311862094822d13ec22d605c9a172abc8b7de
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rhythmbox/default.nix | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/audio/rhythmbox/default.nix

diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
new file mode 100644
index 000000000000..e8bea3ec71c0
--- /dev/null
+++ b/pkgs/applications/audio/rhythmbox/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, fetchurl, pkgconfig
+, python3
+, perl
+, perlPackages
+, gtk3
+, intltool
+, libsoup
+, gnome3
+, tdb
+, json_glib
+, itstool
+, wrapGAppsHook
+, gst_all_1
+, gst_plugins ? with gst_all_1; [ gst-plugins-good gst-plugins-ugly ]
+}:
+let
+  version = "${major}.${minor}";
+  major = "3.2";
+  minor = "1";
+
+in stdenv.mkDerivation rec {
+  name = "rhythmbox-${version}";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/rhythmbox/${major}/${name}.tar.xz";
+    sha256 = "0f3radhlji7rxl760yl2vm49fvfslympxrpm8497acbmbd7wlhxz";
+  };
+
+  buildInputs = [
+    pkgconfig
+
+    python3
+    perl
+    perlPackages.XMLParser
+
+    intltool
+    libsoup
+    tdb
+    json_glib
+    itstool
+
+    gtk3
+    gnome3.libpeas
+    gnome3.totem-pl-parser
+    gnome3.defaultIconTheme
+
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+
+    wrapGAppsHook
+  ] ++ gst_plugins;
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Apps/Rhythmbox;
+    description = "A music playing application for GNOME";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.rasendubi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff3e31623fee..1ce8b2817bff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12934,6 +12934,8 @@ in
 
   photivo = callPackage ../applications/graphics/photivo { };
 
+  rhythmbox = callPackage ../applications/audio/rhythmbox { };
+
   wavesurfer = callPackage ../applications/misc/audio/wavesurfer { };
 
   wireshark-cli = callPackage ../applications/networking/sniffers/wireshark {
