From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Greybird: 2016-03-11 -> 2016-08-16
Date: Thu, 18 Aug 2016 14:24:42 +0000
Message-ID: <17823.patch.3a2cff0e3220@nixpkgs.nixlore.dev>
In-Reply-To: <17823@nixpkgs.nixlore.dev>
References: <17823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17823/commits/3a2cff0e32202953ee60643b5717f702d27a38a5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/greybird/default.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/misc/themes/greybird/default.nix b/pkgs/misc/themes/greybird/default.nix
index fbf55cfc5298..05fc2ab61035 100644
--- a/pkgs/misc/themes/greybird/default.nix
+++ b/pkgs/misc/themes/greybird/default.nix
@@ -1,29 +1,21 @@
-{ stdenv, fetchFromGitHub, gtk-engine-murrine }:
+{ stdenv, fetchFromGitHub, autoreconfHook, sass, glib, libxml2, gdk_pixbuf, librsvg, gtk-engine-murrine }:
 
 stdenv.mkDerivation rec {
   pname = "Greybird";
-  version = "2016-03-11";
+  version = "2016-08-16";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     repo = "${pname}";
     owner = "shimmerproject";
-    rev = "77f3cbd94b0c87f502aaeeaa7fd6347283c876cf";
-    sha256 = "1gqq9j61izdw8arly8kzr629wa904rn6mq48cvlaksknimw0hf2h";
+    rev = "fcaa400df68b1a29bb9dc8eb9c772a241f17c9ea";
+    sha256 = "02f2zlkhi2als39ajq3v91iik708g5a9iyl3cvd65n80gr4jifmr";
   };
 
+  nativeBuildInputs = [ autoreconfHook sass glib libxml2 gdk_pixbuf librsvg ];
+
   buildInputs = [ gtk-engine-murrine ];
   
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/share/themes/${pname}{," Bright"," Compact"," a11y"}
-    cp -a * $out/share/themes/${pname}/
-    mv $out/share/themes/${pname}/xfce-notify-4.0_bright $out/share/themes/${pname}" Bright"/xfce-notify-4.0
-    mv $out/share/themes/${pname}/xfwm4-compact $out/share/themes/${pname}" Compact"/xfwm4
-    mv $out/share/themes/${pname}/xfwm4-a11y $out/share/themes/${pname}" a11y"/xfwm4
-  '';
-
   meta = {
     description = "Grey and blue theme (Gtk, Xfce, Emerald, Metacity, Mutter, Unity)";
     homepage = http://shimmerproject.org/our-projects/greybird/;
