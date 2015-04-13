From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/45] Update to GNOME 3.16.1
Date: Mon, 13 Apr 2015 09:08:10 +0000
Message-ID: <7357.patch.c147e16d3c72@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357/commits/c147e16d3c726a7c38c5ad81692f1e14c5e12308
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.16/apps/bijiben/default.nix    |  4 ++--
 pkgs/desktops/gnome-3/3.16/apps/evolution/default.nix  |  4 ++--
 .../desktops/gnome-3/3.16/apps/file-roller/default.nix |  4 ++--
 pkgs/desktops/gnome-3/3.16/apps/gedit/default.nix      |  4 ++--
 .../desktops/gnome-3/3.16/apps/gnome-boxes/default.nix |  4 ++--
 .../gnome-3/3.16/apps/gnome-clocks/default.nix         |  4 ++--
 .../desktops/gnome-3/3.16/apps/gnome-music/default.nix |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/baobab/default.nix     |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/caribou/default.nix    |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/empathy/default.nix    |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/eog/default.nix        |  4 ++--
 .../3.16/core/evolution-data-server/default.nix        |  4 ++--
 .../gnome-3/3.16/core/gnome-contacts/default.nix       |  8 ++++----
 .../gnome-3/3.16/core/gnome-control-center/default.nix |  4 ++--
 .../gnome-3/3.16/core/gnome-desktop/default.nix        | 10 ++++++----
 .../gnome-3/3.16/core/gnome-dictionary/default.nix     |  4 ++--
 .../gnome-3/3.16/core/gnome-online-miners/default.nix  |  4 ++--
 .../3.16/core/gnome-settings-daemon/default.nix        |  4 ++--
 .../3.16/core/gnome-shell-extensions/default.nix       |  4 ++--
 .../desktops/gnome-3/3.16/core/gnome-shell/default.nix |  4 ++--
 .../gnome-3/3.16/core/gnome-terminal/default.nix       |  4 ++--
 .../gnome-3/3.16/core/gnome-user-docs/default.nix      |  4 ++--
 .../3.16/core/gsettings-desktop-schemas/default.nix    |  4 ++--
 .../gnome-3/3.16/core/gtksourceview/default.nix        |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/gucharmap/default.nix  |  4 ++--
 .../desktops/gnome-3/3.16/core/libgweather/default.nix |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/mutter/default.nix     |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/nautilus/default.nix   |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/yelp-tools/default.nix |  4 ++--
 pkgs/desktops/gnome-3/3.16/core/yelp-xsl/default.nix   |  4 ++--
 pkgs/development/libraries/gtk+/3.16.nix               |  4 ++--
 31 files changed, 68 insertions(+), 66 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.16/apps/bijiben/default.nix b/pkgs/desktops/gnome-3/3.16/apps/bijiben/default.nix
index bd84191c8a84..3bce034507ac 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/bijiben/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/bijiben/default.nix
@@ -5,11 +5,11 @@
 , gnome3, librsvg, gdk_pixbuf, libxml2 }:
 
 stdenv.mkDerivation rec {
-  name = "bijiben-${gnome3.version}.0";
+  name = "bijiben-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/bijiben/${gnome3.version}/${name}.tar.xz";
-    sha256 = "0a4y1xihyr4h4s4nm2yx2rsg2achzwfyzms0ggcs0sw4054in45s";
+    sha256 = "0ndb7bv03rqxh4an44xd4cwxxp5z1wywk9xazmab01jsa0a0zx7r";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/apps/evolution/default.nix b/pkgs/desktops/gnome-3/3.16/apps/evolution/default.nix
index d1261b65e5d8..af60d8906735 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/evolution/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/evolution/default.nix
@@ -7,11 +7,11 @@
 let
   majVer = gnome3.version;
 in stdenv.mkDerivation rec {
-  name = "evolution-${majVer}.0";
+  name = "evolution-${majVer}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution/${majVer}/${name}.tar.xz";
-    sha256 = "16czk00qb730fkp6fn0i60y2s77kj5vaznc8wmr5qmrnia2f86mr";
+    sha256 = "1lm877rrcfy98mpp4iq7m9p8r1nr9kir916n4qin2ygas9zx0qlb";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/apps/file-roller/default.nix b/pkgs/desktops/gnome-3/3.16/apps/file-roller/default.nix
index 868c91e3c3db..d36162e13c2a 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/file-roller/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/file-roller/default.nix
@@ -5,11 +5,11 @@ stdenv.mkDerivation rec {
   name = "file-roller-${version}";
 
   majVersion = gnome3.version;
-  version = "${majVersion}.0";
+  version = "${majVersion}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/file-roller/${majVersion}/${name}.tar.xz";
-    sha256 = "0izdzv5g3xq3qwyzm4yrsd321ccl43x41g75shsnavg7yywyqgjl";
+    sha256 = "12c6lpvc3mi1q10nas64kfcjw2arv3z4955zdfgf4c5wy4dczqyh";
   };
 
   # TODO: support nautilus
diff --git a/pkgs/desktops/gnome-3/3.16/apps/gedit/default.nix b/pkgs/desktops/gnome-3/3.16/apps/gedit/default.nix
index 0a58ec3b16bf..172c817f6f92 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/gedit/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/gedit/default.nix
@@ -4,11 +4,11 @@
 , gnome3, librsvg, gdk_pixbuf, file }:
 
 stdenv.mkDerivation rec {
-  name = "gedit-${gnome3.version}.0";
+  name = "gedit-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gedit/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1jq3vd3hpk4dz0qjxd3zg9d9yhkwa7kl56f5z1id1zg3ngllfikr";
+    sha256 = "0bs0vf773l0k7f4zxqlyb8z772s5dcn7ww0073hs7z3hj0l3lzrc";
   };
 
   propagatedUserEnvPkgs = [ gnome3.gnome_themes_standard ];
diff --git a/pkgs/desktops/gnome-3/3.16/apps/gnome-boxes/default.nix b/pkgs/desktops/gnome-3/3.16/apps/gnome-boxes/default.nix
index 5e7f05c867c7..3b30cdbbcfb7 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/gnome-boxes/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/gnome-boxes/default.nix
@@ -8,11 +8,11 @@
 # TODO: ovirt (optional)
 
 stdenv.mkDerivation rec {
-  name = "gnome-boxes-${gnome3.version}.2";
+  name = "gnome-boxes-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-boxes/${gnome3.version}/${name}.tar.xz";
-    sha256 = "7bfa27a4575c3b84e5818358cc554bc1385ef717aaecdb3d7d48c34b0451ea31";
+    sha256 = "03a8x1bnbchsh2bs86gnwvddnwbf643wp5nrhyvg9j86d57axvs1";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/desktops/gnome-3/3.16/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome-3/3.16/apps/gnome-clocks/default.nix
index d2fec4139e0f..8bdfcfd9f887 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/gnome-clocks/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/gnome-clocks/default.nix
@@ -4,11 +4,11 @@
 , gnome3, librsvg, gdk_pixbuf, geoclue2 }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-clocks-${gnome3.version}.0";
+  name = "gnome-clocks-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-clocks/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1jvi1hyb5zb1hs7sy554d2qrakn4a0662p3ivzj6jr04hj3qjn5f";
+    sha256 = "1k7khghaq7y3j0r3kn9q7dwgi1875bfn4iy0sr1ls14m1p2bl10q";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix b/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix
index 4ce0970f2d22..0ac337383b66 100644
--- a/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/apps/gnome-music/default.nix
@@ -4,11 +4,11 @@
 , makeWrapper, itstool, gnome3, librsvg, gst_all_1 }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-music-${gnome3.version}.0";
+  name = "gnome-music-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-music/${gnome3.version}/${name}.tar.xz";
-    sha256 = "14qa5caq4f9wpbpnpl8lp9354b9p9rxgl2m4g6pchw2vsrh8l3ci";
+    sha256 = "1pyj192kva0swad6w2kaj5shcwpgiflyda6zmsiaximsgzc4as8i";
   };
 
   propagatedUserEnvPkgs = [ gnome3.gnome_themes_standard ];
diff --git a/pkgs/desktops/gnome-3/3.16/core/baobab/default.nix b/pkgs/desktops/gnome-3/3.16/core/baobab/default.nix
index aa800a544d47..87c21e3eb010 100644
--- a/pkgs/desktops/gnome-3/3.16/core/baobab/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/baobab/default.nix
@@ -4,11 +4,11 @@
 , gnome3, librsvg, gdk_pixbuf, file }:
 
 stdenv.mkDerivation rec {
-  name = "baobab-${gnome3.version}.0";
+  name = "baobab-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/baobab/${gnome3.version}/${name}.tar.xz";
-    sha256 = "db29c48892c36ea04f4f74019a24004c2fa54854a08f2d0be55f17d39ee9bf5c";
+    sha256 = "1wnf3yd3qi0xsmm37s6pk23qh095pk1fv9nhqjya1p9svwrh9r0z";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/core/caribou/default.nix b/pkgs/desktops/gnome-3/3.16/core/caribou/default.nix
index 161c19c784c8..c17c2fb891ba 100644
--- a/pkgs/desktops/gnome-3/3.16/core/caribou/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/caribou/default.nix
@@ -5,11 +5,11 @@ let
   majorVersion = "0.4";
 in
 stdenv.mkDerivation rec {
-  name = "caribou-${majorVersion}.18";
+  name = "caribou-${majorVersion}.18.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/caribou/${majorVersion}/${name}.tar.xz";
-    sha256 = "8d94977f3364926600b5f711406e765a9a61aa444609f87a1d435b301e147226";
+    sha256 = "0l1ikx56ddgayvny3s2xv8hs3p23xsclw4zljs3cczv4b89dzymf";
   };
 
   buildInputs = with gnome3;
diff --git a/pkgs/desktops/gnome-3/3.16/core/empathy/default.nix b/pkgs/desktops/gnome-3/3.16/core/empathy/default.nix
index 666f3a6ad68a..ab5ea0cbccaf 100644
--- a/pkgs/desktops/gnome-3/3.16/core/empathy/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/empathy/default.nix
@@ -14,11 +14,11 @@ let
   majorVersion = "3.12";
 in
 stdenv.mkDerivation rec {
-  name = "empathy-${majorVersion}.7";
+  name = "empathy-${majorVersion}.8";
 
   src = fetchurl {
     url = "mirror://gnome/sources/empathy/${majorVersion}/${name}.tar.xz";
-    sha256 = "abcc6e325474d158ba21dfc864183617cf832c3570ccefe9e32f275b94452794";
+    sha256 = "10z6ksia6yx7vg0wsdbk4w6vjgfg3cg3n04jf9bj2vr7kr5zvs7w";
   };
 
   propagatedUserEnvPkgs = [ gnome3.gnome_themes_standard
diff --git a/pkgs/desktops/gnome-3/3.16/core/eog/default.nix b/pkgs/desktops/gnome-3/3.16/core/eog/default.nix
index 1e86592de422..093bab63fe44 100644
--- a/pkgs/desktops/gnome-3/3.16/core/eog/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/eog/default.nix
@@ -3,11 +3,11 @@
 
 
 stdenv.mkDerivation rec {
-  name = "eog-${gnome3.version}.0";
+  name = "eog-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/eog/${gnome3.version}/${name}.tar.xz";
-    sha256 = "289f659ce593adb15868d73895634b5f4445c87fe84715eb598405d1d0e7a85e";
+    sha256 = "1ry10wvd2zq7vv4rf1qz0x1b77sdzaqlxyjbw3a0lccp4f2x2y99";
   };
 
   buildInputs = with gnome3;
diff --git a/pkgs/desktops/gnome-3/3.16/core/evolution-data-server/default.nix b/pkgs/desktops/gnome-3/3.16/core/evolution-data-server/default.nix
index 951921b029c0..7193b8454681 100644
--- a/pkgs/desktops/gnome-3/3.16/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/evolution-data-server/default.nix
@@ -4,11 +4,11 @@
 
 
 stdenv.mkDerivation rec {
-  name = "evolution-data-server-${gnome3.version}.0";
+  name = "evolution-data-server-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution-data-server/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1qhpnb4sig09nlmaxhzkjnlqlrcpjp6jkbsxmr4vsp6sknfbx8ya";
+    sha256 = "0lgb8jvn8kx50692gg1m9klvwm7msvk4f7wm0yl7rj880wbxzvh4";
   };
 
   buildInputs = with gnome3;
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-contacts/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-contacts/default.nix
index e6dbea01ab9c..0983fd266357 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-contacts/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-contacts/default.nix
@@ -3,14 +3,14 @@
 , libchamplain, clutter_gtk, geocode_glib
 , bash, makeWrapper, itstool, folks, libnotify, libxml2
 , gnome3, librsvg, gdk_pixbuf, file, telepathy_glib, nspr, nss
-, libsoup, vala, dbus_glib, automake114x, autoconf }:
+, libsoup, vala, dbus_glib, automake115x, autoconf }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-contacts-${gnome3.version}.0";
+  name = "gnome-contacts-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-contacts/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1v8763g3zfr02zd6sxrgqnmvsrjnqv5nqa5xpjndvh71kgycyyfp";
+    sha256 = "09syi67ijdx9dhsx9c740mf3fhs6z3kaijdr3fyj8gd80h7a3hym";
   };
 
   doCheck = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
                   gdk_pixbuf gnome3.adwaita-icon-theme librsvg
                   libchamplain clutter_gtk geocode_glib
                   hicolor_icon_theme gnome3.adwaita-icon-theme
-                  vala automake114x autoconf db ];
+                  vala automake115x autoconf db ];
 
   preFixup = ''
     for f in "$out/bin/gnome-contacts" "$out/libexec/gnome-contacts-search-provider"; do
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-control-center/default.nix
index 50489483a1c2..affe2d6701ac 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-control-center/default.nix
@@ -10,11 +10,11 @@
 # TODO: bluetooth, wacom, printers
 
 stdenv.mkDerivation rec {
-  name = "gnome-control-center-${gnome3.version}.0";
+  name = "gnome-control-center-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-control-center/${gnome3.version}/${name}.tar.xz";
-    sha256 = "04iv5lirfgywgl3zzx8n740cpjsy31hq82scnpr93vlzc7w9xjnj";
+    sha256 = "07vvmnqjjcc0cblpr6cdmg3693hihpjrq3q30mm3q68pdyfzbjgf";
   };
 
   propagatedUserEnvPkgs = [ gnome3.gnome_themes_standard gnome3.libgnomekbd ];
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-desktop/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-desktop/default.nix
index 2bda3f972e42..fc721f936489 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-desktop/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-desktop/default.nix
@@ -5,7 +5,7 @@
 stdenv.mkDerivation rec {
 
   majorVersion = gnome3.version;
-  minorVersion = "0";
+  minorVersion = "1";
   name = "gnome-desktop-${majorVersion}.${minorVersion}";
 
   # this should probably be setuphook for glib
@@ -15,11 +15,13 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-desktop/${majorVersion}/${name}.tar.xz";
-    sha256 = "05lvik5cdh51xqd332qingph09zdhiaa1kqy9k2sk1simz4pvf8m";
+    sha256 = "0v7md6csbnv55j4kns2q0zjl4040zwf3ld6lc3qvik40fkzzbrjb";
   };
 
-  buildInputs = [ pkgconfig python libxml2Python libxslt which libX11 xkeyboard_config isocodes itstool wayland
-                  gtk3 glib intltool gnome_doc_utils libxkbfile gnome3.gsettings_desktop_schemas gobjectIntrospection ];
+  buildInputs = [ pkgconfig python libxml2Python libxslt which libX11
+                  xkeyboard_config isocodes itstool wayland
+                  gtk3 glib intltool gnome_doc_utils libxkbfile
+                  gnome3.gsettings_desktop_schemas gobjectIntrospection ];
 
   meta = with stdenv.lib; {
     platforms = platforms.linux;
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-dictionary/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-dictionary/default.nix
index 668955276ec6..a99ddbc9eb45 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-dictionary/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-dictionary/default.nix
@@ -4,11 +4,11 @@
 , gnome3, librsvg, gdk_pixbuf, file }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-dictionary-${gnome3.version}.0";
+  name = "gnome-dictionary-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-dictionary/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1jrx8hl1vdgi1yjz74y845lih6p0ma1rpqw9025k1s49l0bpv026";
+    sha256 = "17ha4pmnh9v98hxqy4pr3ri9wsck9njfjwd8qa0gycksmbyd1cag";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-online-miners/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-online-miners/default.nix
index fa20a45af820..a44d31e9ccb1 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-online-miners/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-online-miners/default.nix
@@ -4,11 +4,11 @@
 let
   majVer = "3.14";
 in stdenv.mkDerivation rec {
-  name = "gnome-online-miners-${majVer}.1";
+  name = "gnome-online-miners-${majVer}.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-online-miners/${majVer}/${name}.tar.xz";
-    sha256 = "117pghfnrf5wkxy8dgkqx8s908hrfpvgzik0cnhhqh495yz4hsvc";
+    sha256 = "0bbak8srcrvnw18s4ls5mqaamx9nqdi93lij6yjs0a3q320k22xl";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-settings-daemon/default.nix
index fa9c4fc33384..e4d2d80e9f47 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-settings-daemon/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-settings-daemon/default.nix
@@ -4,11 +4,11 @@
 , docbook_xsl, docbook_xsl_ns, makeWrapper, ibus, xkeyboard_config }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-settings-daemon-${gnome3.version}.0";
+  name = "gnome-settings-daemon-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-settings-daemon/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1w29x2izq59125ga5ncmmaklc8kw7x7rdn6swn26bs23mah1r1g3";
+    sha256 = "1l61h497v57g3iqfmyzjh15z4c4akky3xziymphswzigb1ssv3da";
   };
 
   # fatal error: gio/gunixfdlist.h: No such file or directory
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-shell-extensions/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-shell-extensions/default.nix
index a71fe9ab6880..abb7b882a2bf 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-shell-extensions/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-shell-extensions/default.nix
@@ -4,11 +4,11 @@
 , gnome3, file }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-shell-extensions-${gnome3.version}.0";
+  name = "gnome-shell-extensions-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell-extensions/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1yrm3f6ml6h6g1cihq91zc8mcfs8clzijaby21fzc55wvrwwwwg0";
+    sha256 = "0hd7jskwhrki0s9lmx6vc6rw9y689zp2h7zhlxk90hghy4nkvkc8";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-shell/default.nix
index b3a2e45b8375..94d6240f3f5e 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-shell/default.nix
@@ -8,11 +8,11 @@
 # http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/gnome-base/gnome-shell/gnome-shell-3.10.2.1.ebuild?revision=1.3&view=markup
 
 stdenv.mkDerivation rec {
-  name = "gnome-shell-${gnome3.version}.0";
+  name = "gnome-shell-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${gnome3.version}/${name}.tar.xz";
-    sha256 = "0ap6br9sdqyw56x8zszrc3m0d7gqns8cz5dg5c760na6328m3kfa";
+    sha256 = "00gjdfaznpnspb4jmjc19axiz6snd9drvqmzpq4sw0xh1ysgpncv";
   };
 
   buildInputs = with gnome3;
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-terminal/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-terminal/default.nix
index 5202679766a2..4a07dbee129b 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-terminal/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-terminal/default.nix
@@ -5,13 +5,13 @@
 stdenv.mkDerivation rec {
 
   versionMajor = gnome3.version;
-  versionMinor = "0";
+  versionMinor = "1";
 
   name = "gnome-terminal-${versionMajor}.${versionMinor}";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-terminal/${versionMajor}/${name}.tar.xz";
-    sha256 = "1s3zwqxs4crlqmh6l7s7n87pbmh2nnjdvhxlkalh58pbl0bk0qrd";
+    sha256 = "0nxlsz9hwajqfrblvqzc09599dra3van2znmcknnhjcfv3slvkkx";
   };
 
   buildInputs = [ gnome3.gtk gnome3.gsettings_desktop_schemas gnome3.vte appdata-tools
diff --git a/pkgs/desktops/gnome-3/3.16/core/gnome-user-docs/default.nix b/pkgs/desktops/gnome-3/3.16/core/gnome-user-docs/default.nix
index e7d1c934333f..969459aad319 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gnome-user-docs/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gnome-user-docs/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, pkgconfig, file, gnome3, itstool, libxml2, intltool }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-user-docs-${gnome3.version}.0";
+  name = "gnome-user-docs-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-user-docs/${gnome3.version}/${name}.tar.xz";
-    sha256 = "031gmqllbl9jn77c94xzx55rm1wq8i4cwkxdzdla9c8aq82xshyc";
+    sha256 = "0cck9hnp9az6qan97cv2d5lxlnzfss38h73g1a6dbspl4bnghy4n";
   };
 
   buildInputs = [ pkgconfig gnome3.yelp itstool libxml2 intltool ];
diff --git a/pkgs/desktops/gnome-3/3.16/core/gsettings-desktop-schemas/default.nix b/pkgs/desktops/gnome-3/3.16/core/gsettings-desktop-schemas/default.nix
index 94a4d6c164da..a13b17fe5e0e 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gsettings-desktop-schemas/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gsettings-desktop-schemas/default.nix
@@ -5,14 +5,14 @@
 stdenv.mkDerivation rec {
 
   versionMajor = gnome3.version;
-  versionMinor = "0";
+  versionMinor = "1";
   moduleName   = "gsettings-desktop-schemas";
 
   name = "${moduleName}-${versionMajor}.${versionMinor}";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${moduleName}/${versionMajor}/${name}.tar.xz";
-    sha256 = "02dp1hl38k16m9abydfca1n236mdazqdz0p3n92s7haf9mdqsf16";
+    sha256 = "0q9l9fr90pcb3s6crbxkj3wiwn7wp9zfpv7bdxkadj0hspd9zzkl";
   };
 
   buildInputs = [ glib gobjectIntrospection ];
diff --git a/pkgs/desktops/gnome-3/3.16/core/gtksourceview/default.nix b/pkgs/desktops/gnome-3/3.16/core/gtksourceview/default.nix
index 54d6486026a5..ececde37a628 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gtksourceview/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gtksourceview/default.nix
@@ -2,11 +2,11 @@
 , libxml2Python, perl, intltool, gettext, gnome3 }:
 
 stdenv.mkDerivation rec {
-  name = "gtksourceview-${gnome3.version}.0";
+  name = "gtksourceview-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtksourceview/${gnome3.version}/${name}.tar.xz";
-    sha256 = "068d3cks7vhkhs5j4h76kqh5pfc3nkkrh9xlkx805fk5kdfy56jd";
+    sha256 = "030v7x1dmx5blqi9jcknsjd91jppbpl7f4z69k8c8kklr939i7k6";
   };
 
   buildInputs = [ pkgconfig atk cairo glib gtk3 pango
diff --git a/pkgs/desktops/gnome-3/3.16/core/gucharmap/default.nix b/pkgs/desktops/gnome-3/3.16/core/gucharmap/default.nix
index 42f6c15f957a..454196df7a6b 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gucharmap/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gucharmap/default.nix
@@ -6,11 +6,11 @@
 # use packaged gnome3.adwaita-icon-theme 
 
 stdenv.mkDerivation rec {
-  name = "gucharmap-${gnome3.version}.0";
+  name = "gucharmap-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gucharmap/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1cywlrzrd4rdga12c3hanx2kzgyfdlns9p1j88ymah46iywks7zq";
+    sha256 = "1l26prbi5dmzxs62fz3vrhsif9jwqw4065qxp8hnc8bv34h59phw";
   };
 
   doCheck = true;
diff --git a/pkgs/desktops/gnome-3/3.16/core/libgweather/default.nix b/pkgs/desktops/gnome-3/3.16/core/libgweather/default.nix
index 9f9c04e5c21a..571fc73e0398 100644
--- a/pkgs/desktops/gnome-3/3.16/core/libgweather/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/libgweather/default.nix
@@ -2,11 +2,11 @@
 , pango, gdk_pixbuf, atk, tzdata, gnome3 }:
 
 stdenv.mkDerivation rec {
-  name = "libgweather-${gnome3.version}.0";
+  name = "libgweather-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/libgweather/${gnome3.version}/${name}.tar.xz";
-    sha256 = "0x1z6wv7hdw2ivlkifcbd940zyrnvqvc4zh2drgvd2r6jmd7bjza";
+    sha256 = "1zadscn3i86fy7xpqiyw14pvz4f5cdw50ir77wd0zfr72hk5a2fv";
   };
 
   makeFlags = "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/ INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0";
diff --git a/pkgs/desktops/gnome-3/3.16/core/mutter/default.nix b/pkgs/desktops/gnome-3/3.16/core/mutter/default.nix
index cb5c2bca61c1..3df5d9f55d9a 100644
--- a/pkgs/desktops/gnome-3/3.16/core/mutter/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/mutter/default.nix
@@ -4,11 +4,11 @@
 
 
 stdenv.mkDerivation rec {
-  name = "mutter-${gnome3.version}.0";
+  name = "mutter-${gnome3.version}.1.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${gnome3.version}/${name}.tar.xz";
-    sha256 = "1586hk56hlmwyfaiaz8m5ajiapxwr4z21i01slsfzlgdwz755h5j";
+    sha256 = "07059jmwhc7zf2gww2xw94hhy4csjj2v30ivyzllbas2nvv88l3r";
   };
 
   # fatal error: gio/gunixfdlist.h: No such file or directory
diff --git a/pkgs/desktops/gnome-3/3.16/core/nautilus/default.nix b/pkgs/desktops/gnome-3/3.16/core/nautilus/default.nix
index d177a2e5cfeb..6d004ceb2a37 100644
--- a/pkgs/desktops/gnome-3/3.16/core/nautilus/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/nautilus/default.nix
@@ -3,11 +3,11 @@
 , libnotify, makeWrapper, exempi, librsvg, tracker }:
 
 stdenv.mkDerivation rec {
-  name = "nautilus-${gnome3.version}.0";
+  name = "nautilus-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${gnome3.version}/${name}.tar.xz";
-    sha256 = "0ydqagrkwzc7bycrjjllrin9lsdyyvkqn0vvn8j8xas2dzgmqjyn";
+    sha256 = "0y83adhfaq4ns01rdkqmrvdwj0ch2pb10hl43as98kqqzm0qxs3y";
   };
 
   buildInputs = [ pkgconfig libxml2 dbus_glib shared_mime_info libexif gtk libunique intltool exempi librsvg
diff --git a/pkgs/desktops/gnome-3/3.16/core/yelp-tools/default.nix b/pkgs/desktops/gnome-3/3.16/core/yelp-tools/default.nix
index 18c50c37e804..adf01c6df845 100644
--- a/pkgs/desktops/gnome-3/3.16/core/yelp-tools/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/yelp-tools/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, libxml2, libxslt, itstool, gnome3, pkgconfig }:
 
 let
-  majVer = "3.14";
+  majVer = gnome3.version;
 in stdenv.mkDerivation rec {
   name = "yelp-tools-${majVer}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/yelp-tools/${majVer}/${name}.tar.xz";
-    sha256 = "03zn41jz6f3mvq0jd1r71g6wxdbn942r2m82yr6kknyjynx240h0";
+    sha256 = "177qzvj5w019isdp41qxqcys2kc4sq2x6dqhqn6l9ipib8a6rxml";
   };
 
   buildInputs = [ libxml2 libxslt itstool gnome3.yelp_xsl pkgconfig ];
diff --git a/pkgs/desktops/gnome-3/3.16/core/yelp-xsl/default.nix b/pkgs/desktops/gnome-3/3.16/core/yelp-xsl/default.nix
index ab8a31f8abbc..3ade5f355d44 100644
--- a/pkgs/desktops/gnome-3/3.16/core/yelp-xsl/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/yelp-xsl/default.nix
@@ -2,11 +2,11 @@
 , itstool, libxml2, libxslt, gnome3 }:
 
 stdenv.mkDerivation rec {
-  name = "yelp-xsl-${gnome3.version}.0";
+  name = "yelp-xsl-${gnome3.version}.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/yelp-xsl/${gnome3.version}/${name}.tar.xz";
-    sha256 = "0ndnmv1nh51gl5013pr6p2kx6fjk5jg3hjv08jwn1xl60qlpmcky";
+    sha256 = "0jhpni4mmfvj3xf57rjm61nc8d0x66hz9gd1ywws5lh39g6fx59j";
   };
 
   doCheck = true;
diff --git a/pkgs/development/libraries/gtk+/3.16.nix b/pkgs/development/libraries/gtk+/3.16.nix
index 5b3dc56c9da2..84bea07602fd 100644
--- a/pkgs/development/libraries/gtk+/3.16.nix
+++ b/pkgs/development/libraries/gtk+/3.16.nix
@@ -10,7 +10,7 @@ assert cupsSupport -> cups != null;
 
 let
   ver_maj = "3.16";
-  ver_min = "0";
+  ver_min = "2";
   version = "${ver_maj}.${ver_min}";
 in
 stdenv.mkDerivation rec {
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk+/${ver_maj}/gtk+-${version}.tar.xz";
-    sha256 = "ce617318fe18092383cf6ed5d8c688a95a97f2d4c68481317a6a531e288c26ea";
+    sha256 = "1yhwg2l72l3khfkprydcjlpxjrg11ccqfc80sjl56llz3jk66fd0";
   };
 
   nativeBuildInputs = [ pkgconfig gettext gobjectIntrospection perl ];
