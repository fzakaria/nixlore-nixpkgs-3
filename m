From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neverball: 1.6.0 -> 2026.1-alpha.2
Date: Mon, 18 May 2026 22:50:59 +0000
Message-ID: <521749.patch.9b9360d3e2b2@nixpkgs.nixlore.dev>
In-Reply-To: <521749@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749/commits/9b9360d3e2b25a1332c26c07e925930c40ba11e3
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neverball/package.nix | 120 +++++++++++++++-----------
 1 file changed, 71 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
index 8391bf1a590f..8342f419e130 100644
--- a/pkgs/by-name/ne/neverball/package.nix
+++ b/pkgs/by-name/ne/neverball/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitHub,
   SDL2,
   libGL,
   libpng,
@@ -12,31 +11,35 @@
   libvorbis,
   gettext,
   physfs,
+  curl,
   iconv,
   makeBinaryWrapper,
+  copyDesktopItems,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neverball";
-  version = "1.6.0";
-  src = fetchurl {
-    url = "https://neverball.org/neverball-${finalAttrs.version}.tar.gz";
-    sha256 = "184gm36c6p6vaa6gwrfzmfh86klhnb03pl40ahsjsvprlk667zkk";
+  version = "2026.1-alpha.2";
+
+  src = fetchFromGitHub {
+    owner = "Neverball";
+    repo = "neverball";
+    tag = "neverball-${finalAttrs.version}";
+    hash = "sha256-cj0a5/n+6mVC2SnzVnYS4Tr3fAqWpqBAlveP0Woie+Y=";
   };
-  patches = [
-    # Pull upstream fix for -fno-common toolchains
-    #   https://github.com/Neverball/neverball/pull/198
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/Neverball/neverball/commit/a42492b8db06934c7a794630db92e3ff6ebaadaa.patch";
-      sha256 = "0sqyxfwpl4xxra8iz87j5rxzwani16xra2xl4l5z61shvq30308h";
-    })
-  ];
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     iconv
     makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
   ];
+
   buildInputs = [
     libpng
     SDL2
@@ -46,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     gettext
     physfs
+    curl
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
@@ -54,49 +58,65 @@ stdenv.mkDerivation (finalAttrs: {
   dontPatchELF = true;
 
   postPatch = ''
-    sed -i -e 's@\./data@'$out/share/neverball/data@ share/base_config.h Makefile
-    sed -i -e 's@\./locale@'$out/share/neverball/locale@ share/base_config.h Makefile
-    sed -i -e 's@-lvorbisfile@-lvorbisfile${
-      lib.optionalString (!stdenv.hostPlatform.isDarwin) " -lX11"
-      + lib.optionalString stdenv.cc.isGNU " -lgcc_s"
-    }@' Makefile
+    # GitHub source archives do not contain .git, so scripts/version.sh uses this fallback.
+    substituteInPlace neverball-version.txt \
+      --replace-fail '1.6.0' '${finalAttrs.version}'
+
+    substituteInPlace share/base_config.h Makefile \
+      --replace-fail './data' "$out/share/neverball/data" \
+      --replace-fail './locale' "$out/share/neverball/locale"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for game in ball putt; do
-      pushd macosx/xcode/''${game}_items/
-      substituteInPlace Info.plist --replace-fail '1.5.3' "$version"
-      iconv -f UTF-16LE -t UTF-8 English.lproj/InfoPlist.strings > English.lproj/InfoPlist.strings.tmp
-      substituteInPlace English.lproj/InfoPlist.strings.tmp --replace-fail '1.5.3' "$version" --replace-fail '2002-2009' '2002-2014'
-      iconv -f UTF-8 -t UTF-16LE English.lproj/InfoPlist.strings.tmp > English.lproj/InfoPlist.strings
-      rm English.lproj/InfoPlist.strings.tmp
-      popd
-    done
+    substituteInPlace Makefile --replace-fail '-lvorbisfile' '-lvorbisfile -liconv'
   '';
 
   # The map generation code requires a writable HOME
   preConfigure = "export HOME=$TMPDIR";
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/neverball
     cp -R data locale $out/share/neverball
-    ${
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          mkdir -p $out/Applications/Never{ball,putt}.app/Contents/{MacOS,Resources}
-          for game in ball putt; do
-            cp never$game $out/Applications/Never$game.app/Contents/MacOS/Never$game
-            makeWrapper $out/Applications/Never$game.app/Contents/MacOS/Never$game $out/bin/never$game
-            cp macosx/xcode/''${game}_items/Info.plist $out/Applications/Never$game.app/Contents/Info.plist
-            cp -r macosx/icons/never$game.icns macosx/xcode/''${game}_items/English.lproj $out/Applications/Never$game.app/Contents/Resources/
-          done
-        ''
-      else
-        ''
-          cp neverball $out/bin
-          cp neverputt $out/bin
-        ''
-    }
-    cp mapc $out/bin
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for game in ball putt; do
+        app=$out/Applications/Never$game.app
+        mkdir -p $app/Contents/{MacOS,Resources}
+
+        cp never$game $app/Contents/MacOS/never$game
+        makeWrapper $app/Contents/MacOS/never$game $out/bin/never$game
+
+        sed -e "s/@VERSION@/$version/g" \
+            -e "s/Neverball/Never$game/g" \
+            -e "s/neverball/never$game/g" \
+            dist/macos/Info.plist.in > $app/Contents/Info.plist
+        cp dist/macos/neverball.icns $app/Contents/Resources/never$game.icns
+      done
+    ''}
+
+    cp mapc $out/bin;
+
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm755 neverball $out/bin/neverball
+      install -Dm755 neverputt $out/bin/neverputt
+
+      install -Dm644 dist/neverball.desktop.in $out/share/applications/neverball.desktop
+      install -Dm644 dist/neverputt.desktop.in $out/share/applications/neverputt.desktop
+
+      for size in 16 24 32 48 64 128 256 512; do
+          install -Dm644 dist/neverputt_''${size}.png \
+            $out/share/icons/hicolor/''${size}x''${size}/apps/neverputt.png
+      done
+
+      install -Dm644 dist/neverball.metainfo.xml $out/share/metainfo/neverball.metainfo.xml
+    ''}
+
+    install -Dm644 dist/neverball.6 $out/share/man/man6/neverball.6
+    install -Dm644 dist/neverputt.6 $out/share/man/man6/neverputt.6
+    install -Dm644 dist/mapc.1 $out/share/man/man1/mapc.1
+
+    runHook postInstall
   '';
 
   enableParallelBuilding = true;
@@ -104,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://neverball.org/";
     description = "Tilt the floor to roll a ball";
+    changelog = "https://github.com/Neverball/neverball/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       gpl2Plus
       ijg
@@ -115,5 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
       philocalyst
     ];
     platforms = with lib.platforms; linux ++ darwin;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 })
