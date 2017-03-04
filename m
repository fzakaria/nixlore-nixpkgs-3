From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix .sif saving inkscape
Date: Sat, 04 Mar 2017 18:13:24 +0000
Message-ID: <23494.patch.fcc647ccc5f3@nixpkgs.nixlore.dev>
In-Reply-To: <23494@nixpkgs.nixlore.dev>
References: <23494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23494/commits/fcc647ccc5f357ddde896f0d280bc615262cfdc8
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 2f72d00bd15f..3e4b19b7e71c 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -7,6 +7,7 @@
 
 let 
   python2Env = python2.withPackages(ps: with ps; [ numpy lxml ]);
+  # when changing test saving as .sif
 in
 
 stdenv.mkDerivation rec {
@@ -31,12 +32,21 @@ stdenv.mkDerivation rec {
     libxml2 libxslt glib gtkmm2 glibmm libsigcxx lcms boost gettext
     makeWrapper intltool gsl poppler imagemagick libwpg librevenge
     libvisio libcdr libexif automake114x cmake
+
+    python2 # provides toPythonPath
   ];
 
   enableParallelBuilding = true;
 
   postInstall = ''
     # Make sure PyXML modules can be found at run-time.
+    for i in "$out/bin/"*
+    do
+      wrapProgram "$i" \
+        --prefix PYTHONPATH : $(toPythonPath "${python2Env}") \
+        --prefix PATH       : ${python2Env}/bin || \
+        exit 2
+    done
     rm "$out/share/icons/hicolor/icon-theme.cache"
   '';
 
