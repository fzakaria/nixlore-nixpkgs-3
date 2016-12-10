From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flat-plat-gtk-theme: remove build dependency on gnome-shell
Date: Sat, 10 Dec 2016 09:15:03 +0000
Message-ID: <21037.patch.500816150fb9@nixpkgs.nixlore.dev>
In-Reply-To: <21037@nixpkgs.nixlore.dev>
References: <21037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21037/commits/500816150fb973287401bf4ca28142d1cc49857b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/flat-plat/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/themes/flat-plat/default.nix b/pkgs/misc/themes/flat-plat/default.nix
index c9c0812d7a22..1b8f4f2d1105 100644
--- a/pkgs/misc/themes/flat-plat/default.nix
+++ b/pkgs/misc/themes/flat-plat/default.nix
@@ -11,14 +11,16 @@ stdenv.mkDerivation rec {
     sha256 = "1w4b16cp2yv5rpijcqywlzrs3xjkvg8ppp2rfls1kvxq12rz4jkb";
   };
 
-  nativeBuildInputs = [ gnome3.gnome_shell libxml2 ];
+  nativeBuildInputs = [ gnome3.glib libxml2 ];
 
   buildInputs = [ gnome3.gnome_themes_standard gtk-engine-murrine ];
 
   dontBuild = true;
 
   installPhase = ''
-    substituteInPlace install.sh --replace /usr ""
+    sed -i install.sh \
+      -e "s|^gnomever=.*$|gnomever=${gnome3.version}|" \
+      -e "s|/usr||"
     destdir="$out" ./install.sh
     rm $out/share/themes/*/COPYING
   '';
