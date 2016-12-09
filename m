From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flat-plat-gtk-theme: eba3be5 -> 2016-12-03
Date: Fri, 09 Dec 2016 20:53:33 +0000
Message-ID: <21027.patch.8bdf8b7b51e8@nixpkgs.nixlore.dev>
In-Reply-To: <21027@nixpkgs.nixlore.dev>
References: <21027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21027/commits/8bdf8b7b51e8a5eef0bb1e1df6419d129fe48f76
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/flat-plat/default.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/themes/flat-plat/default.nix b/pkgs/misc/themes/flat-plat/default.nix
index 342fc1277c9b..c9c0812d7a22 100644
--- a/pkgs/misc/themes/flat-plat/default.nix
+++ b/pkgs/misc/themes/flat-plat/default.nix
@@ -1,29 +1,33 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, gnome3, libxml2, gtk-engine-murrine }:
 
 stdenv.mkDerivation rec {
-  name = "flat-plat-gtk-theme-eba3be5";
+  name = "flat-plat-gtk-theme-${version}";
+  version = "2016-12-03";
 
   src = fetchFromGitHub {
     owner = "nana-4";
     repo = "Flat-Plat";
-    rev = "eba3be5eafd1140e1edb8b02411edb2f6c78b0ca";
-    sha256 = "0vfdnrxspdwg4jr025dwjmdcrqnblhlw666v5b7qhkxymibp5j7h";
+    rev = "49a5a51ec1a5835ff04ba2c62c9bccbd3f49bbe6";
+    sha256 = "1w4b16cp2yv5rpijcqywlzrs3xjkvg8ppp2rfls1kvxq12rz4jkb";
   };
 
+  nativeBuildInputs = [ gnome3.gnome_shell libxml2 ];
+
+  buildInputs = [ gnome3.gnome_themes_standard gtk-engine-murrine ];
+
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/share/themes/Flat-Plat
-    rm .gitignore COPYING README.md
-    cp -r . $out/share/themes/Flat-Plat
+    substituteInPlace install.sh --replace /usr ""
+    destdir="$out" ./install.sh
+    rm $out/share/themes/*/COPYING
   '';
 
   meta = with stdenv.lib; {
-    description = "A Material Design-like flat theme for GTK3, GTK2, and GNOME Shell";
+    description = "A Material Design-like theme for GTK+ based desktop environments";
     homepage = https://github.com/nana-4/Flat-Plat;
     license = licenses.gpl2;
-    maintainers = [ maintainers.mounium ];
     platforms = platforms.all;
+    maintainers = [ maintainers.mounium ];
   };
 }
-
