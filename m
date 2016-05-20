From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] numix-gtk-theme: 2.5.1 -> 2016-05-19
Date: Fri, 20 May 2016 15:04:34 +0000
Message-ID: <15582.patch.603db7fa6ff7@nixpkgs.nixlore.dev>
In-Reply-To: <15582@nixpkgs.nixlore.dev>
References: <15582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15582/commits/603db7fa6ff7515bc92a40c02725e918f3665040
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/numix-gtk-theme/default.nix | 30 ++++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/misc/themes/numix-gtk-theme/default.nix b/pkgs/misc/themes/numix-gtk-theme/default.nix
index 555e1ef508c8..f57c1fba1fc5 100644
--- a/pkgs/misc/themes/numix-gtk-theme/default.nix
+++ b/pkgs/misc/themes/numix-gtk-theme/default.nix
@@ -1,25 +1,31 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchFromGitHub, sass, glib, libxml2, gdk_pixbuf
+, gtk-engine-murrine
+}:
 
 stdenv.mkDerivation rec {
-  version = "2.5.1";
+  version = "2016-05-19";
   name = "numix-gtk-theme-${version}";
-  
-  src = fetchurl {
-    url = "https://github.com/numixproject/Numix/archive/v${version}.tar.gz";
-    sha256 = "0y6c4xr2n9sygxhgviwd97l02n17n53bkpfp62srkm05cq0jy87k";
+
+  src = fetchFromGitHub {
+    repo = "numix-gtk-theme";
+    owner = "numixproject";
+    rev = "266945047ad8c148d36d0d1f00b39730b84482a9";
+    sha256 = "108qjqwn9shqjkbadyw79y1wbq5ndv30x7xw5wjmbcss5jikr3v1";
   };
 
-  dontBuild = true;
+  nativeBuildInputs = [ sass glib libxml2 gdk_pixbuf ];
+
+  buildInputs = [ gtk-engine-murrine ];
 
   installPhase = ''
-    install -dm 755 $out/share/themes/Numix
-    cp -dr --no-preserve='ownership' {LICENSE,CREDITS,index.theme,gtk-2.0,gtk-3.0,metacity-1,openbox-3,unity,xfce-notify-4.0,xfwm4} $out/share/themes/Numix/
+    make install DESTDIR="$out"
   '';
-  
+
   meta = {
-    description = "Numix GTK theme";
+    description = "Modern flat theme with a combination of light and dark elements (GNOME, Unity, Xfce and Openbox)";
     homepage = https://numixproject.org;
-    license = stdenv.lib.licenses.gpl3;
+    license = stdenv.lib.licenses.gpl3Plus;
     platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
   };
 }
