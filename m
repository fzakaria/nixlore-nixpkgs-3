From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] springlobby: minor changes
Date: Tue, 22 May 2018 23:47:44 +0000
Message-ID: <40946.patch.7d4af112640b@nixpkgs.nixlore.dev>
In-Reply-To: <40946@nixpkgs.nixlore.dev>
References: <40946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40946/commits/7d4af112640bf2bd931e3a79ab26d218061e817c
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/spring/springlobby.nix | 75 ++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 27 deletions(-)

diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
index 34db9492a726..91af84e69c15 100644
--- a/pkgs/games/spring/springlobby.nix
+++ b/pkgs/games/spring/springlobby.nix
@@ -1,46 +1,67 @@
 { stdenv, fetchurl, cmake, wxGTK30, openal, pkgconfig, curl, libtorrentRasterbar
 , libpng, libX11, gettext, bash, gawk, boost, libnotify, gtk2, doxygen
-, makeWrapper, glib, minizip, alure, pcre, jsoncpp, buildFHSUserEnv, SDL2, libGLU, curlFull }:
-let
-  version = "0.264";
+, makeWrapper, glib, minizip, alure, pcre, jsoncpp, buildFHSUserEnv, SDL2
+, libGLU, curlFull }:
 
-  meta = with stdenv.lib; {
-    homepage = http://springlobby.info/;
-    repositories.git = git://github.com/springlobby/springlobby.git;
-    description = "Cross-platform lobby client for the Spring RTS project";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ phreedom qknight domenkozar ];
-    platforms = platforms.linux;
-  };
+let
   springlobby = stdenv.mkDerivation rec {
     name = "springlobby-${version}";
-    inherit version;
-    inherit meta;
+    version = "0.264";
 
     src = fetchurl {
       url = "http://www.springlobby.info/tarballs/springlobby-${version}.tar.bz2";
       sha256 = "5d3c98169a4c9106dd6f112823cfa0e44846cedca3920050151472bfb75561c4";
     };
 
-    nativeBuildInputs = [ pkgconfig ];
+    nativeBuildInputs = [
+      cmake
+      doxygen
+      makeWrapper
+      pkgconfig
+    ];
+    
     buildInputs = [
-      cmake wxGTK30 openal curl gettext libtorrentRasterbar pcre jsoncpp
-      boost libpng libX11 libnotify gtk2 doxygen makeWrapper glib minizip alure
+      alure
+      boost
+      curl
+      doxygen
+      gettext
+      glib
+      gtk2
+      jsoncpp
+      libX11
+      libnotify
+      libpng
+      libtorrentRasterbar
+      minizip
+      openal
+      pcre
+      wxGTK30
     ];
 
-    patches = [ ./revert_58b423e.patch ]; # Allows springLobby to continue using system installed spring until #707 is fixed
+    patches = [
+      # Allows springLobby to continue using system installed spring until
+      # https://github.com/springlobby/springlobby/issues/707 is fixed:
+      ./revert_58b423e.patch
+    ];
 
     enableParallelBuilding = true;
 
-    postInstall = ''
-      wrapProgram $out/bin/springlobby
-    '';
-
+    postInstall = "wrapProgram $out/bin/springlobby";
+    
+    meta = with stdenv.lib; {
+      description = "Cross-platform lobby client for the Spring RTS project";
+      homepage = http://springlobby.info/;
+      license = licenses.gpl2Plus;
+      maintainers = with maintainers; [ phreedom qknight domenkozar ];
+      platforms = platforms.linux;
+    };
   };
 in
-  buildFHSUserEnv {
-    name = "springlobby";
-    targetPkgs = pkgs: [ springlobby SDL2 libGLU openal curlFull ];
-    runScript = "springlobby";
-    inherit meta;
-  }
+
+buildFHSUserEnv {
+  name = "springlobby";
+  targetPkgs = _: [ curlFull libGLU openal SDL2 springlobby ];
+  runScript = "springlobby";
+  inherit (springlobby) meta;
+}
