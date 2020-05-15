From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gobject-introspection: more clean-ups
Date: Fri, 15 May 2020 19:35:47 +0000
Message-ID: <87904.patch.fbb86b1fa81a@nixpkgs.nixlore.dev>
In-Reply-To: <87904@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904/commits/fbb86b1fa81ae7f29c6775066f6ce089db5ff6d3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove glibcLocales now that glibc contains C.UTF-8
* remove libintl, that should be in by default or something
* update homepage
* add gnome team to maintainers
* remove the temporary libregress closer its creation
---
 .../libraries/gobject-introspection/default.nix    | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 1a92afc98591..7ff5498e5a95 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -8,11 +8,9 @@
 , pkg-config
 , libffi
 , python3
-, libintl
 , cctools
 , cairo
 , gnome3
-, glibcLocales
 , substituteAll
 , nixStoreDir ? builtins.storeDir
 , x11Support ? true
@@ -58,8 +56,6 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    libintl
-    glibcLocales
   ];
 
   buildInputs = [
@@ -84,9 +80,7 @@ stdenv.mkDerivation rec {
 
   doCheck = !stdenv.isAarch64;
 
-  LC_ALL = "en_US.UTF-8"; # for tests
-
-  preBuild = ''
+  preCheck = ''
     # Our gobject-introspection patches make the shared library paths absolute
     # in the GIR files. When running tests, the library is not yet installed,
     # though, so we need to replace the absolute path with a local one during build.
@@ -95,7 +89,7 @@ stdenv.mkDerivation rec {
     ln -s $PWD/tests/scanner/libregress-1.0${stdenv.targetPlatform.extensions.sharedLibrary} $out/lib/libregress-1.0${stdenv.targetPlatform.extensions.sharedLibrary}
   '';
 
-  preInstall = ''
+  postCheck = ''
     rm $out/lib/libregress-1.0${stdenv.targetPlatform.extensions.sharedLibrary}
   '';
 
@@ -109,8 +103,8 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A middleware layer between C libraries and language bindings";
-    homepage = "http://live.gnome.org/GObjectIntrospection";
-    maintainers = with maintainers; [ lovek323 lethalman ];
+    homepage = "https://gi.readthedocs.io/";
+    maintainers = teams.gnome.members ++ (with maintainers; [ lovek323 ]);
     platforms = platforms.unix;
     license = with licenses; [ gpl2 lgpl2 ];
 
