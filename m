From: "Herman Fries" <baracoder@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] springlobby: 0.255 -> 0.264 with buildFHSUserEnv
Date: Tue, 22 May 2018 23:47:43 +0000
Message-ID: <40946.patch.8d5767468b5a@nixpkgs.nixlore.dev>
In-Reply-To: <40946@nixpkgs.nixlore.dev>
References: <40946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40946/commits/8d5767468b5a59b8ee3150a400e8c154b6706517
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to drop the dependency on spring, which is
currently broken and to use spring versions downloaded by
springlobby instead
---
 pkgs/games/spring/springlobby.nix | 64 +++++++++++++++++--------------
 1 file changed, 36 insertions(+), 28 deletions(-)

diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
index 36256d31fda7..34db9492a726 100644
--- a/pkgs/games/spring/springlobby.nix
+++ b/pkgs/games/spring/springlobby.nix
@@ -1,31 +1,8 @@
 { stdenv, fetchurl, cmake, wxGTK30, openal, pkgconfig, curl, libtorrentRasterbar
-, libpng, libX11, gettext, bash, gawk, boost, libnotify, gtk2, doxygen, spring
-, makeWrapper, glib, minizip, alure, pcre, jsoncpp }:
-
-stdenv.mkDerivation rec {
-  name = "springlobby-${version}";
-  version = "0.255";
-
-  src = fetchurl {
-    url = "http://www.springlobby.info/tarballs/springlobby-${version}.tar.bz2";
-    sha256 = "12iv6h1mz998lzxc2jwkza0m1yvaaq8h05k36i85xyp7g90197jw";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    cmake wxGTK30 openal curl gettext libtorrentRasterbar pcre jsoncpp
-    boost libpng libX11 libnotify gtk2 doxygen makeWrapper glib minizip alure
-  ];
-
-  patches = [ ./revert_58b423e.patch ]; # Allows springLobby to continue using system installed spring until #707 is fixed
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    wrapProgram $out/bin/springlobby \
-      --prefix PATH : "${spring}/bin" \
-      --set SPRING_BUNDLE_DIR "${spring}/lib"
-  '';
+, libpng, libX11, gettext, bash, gawk, boost, libnotify, gtk2, doxygen
+, makeWrapper, glib, minizip, alure, pcre, jsoncpp, buildFHSUserEnv, SDL2, libGLU, curlFull }:
+let
+  version = "0.264";
 
   meta = with stdenv.lib; {
     homepage = http://springlobby.info/;
@@ -35,4 +12,35 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ phreedom qknight domenkozar ];
     platforms = platforms.linux;
   };
-}
+  springlobby = stdenv.mkDerivation rec {
+    name = "springlobby-${version}";
+    inherit version;
+    inherit meta;
+
+    src = fetchurl {
+      url = "http://www.springlobby.info/tarballs/springlobby-${version}.tar.bz2";
+      sha256 = "5d3c98169a4c9106dd6f112823cfa0e44846cedca3920050151472bfb75561c4";
+    };
+
+    nativeBuildInputs = [ pkgconfig ];
+    buildInputs = [
+      cmake wxGTK30 openal curl gettext libtorrentRasterbar pcre jsoncpp
+      boost libpng libX11 libnotify gtk2 doxygen makeWrapper glib minizip alure
+    ];
+
+    patches = [ ./revert_58b423e.patch ]; # Allows springLobby to continue using system installed spring until #707 is fixed
+
+    enableParallelBuilding = true;
+
+    postInstall = ''
+      wrapProgram $out/bin/springlobby
+    '';
+
+  };
+in
+  buildFHSUserEnv {
+    name = "springlobby";
+    targetPkgs = pkgs: [ springlobby SDL2 libGLU openal curlFull ];
+    runScript = "springlobby";
+    inherit meta;
+  }
