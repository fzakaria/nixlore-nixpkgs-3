From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neverball: update to 1.7.0-alpha.3
Date: Mon, 18 May 2026 22:50:59 +0000
Message-ID: <521749.patch.5aa6fab19ee0@nixpkgs.nixlore.dev>
In-Reply-To: <521749@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749/commits/5aa6fab19ee0bda9475ddd6285764345a889401b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518225059.vX9QvSUxQdWiJEn8I7lsW_AoGStFyFowpGK99LzH6A0@z>

Update the game to the 1.7.0-alpha.3 source, install both game binaries and the map compiler, and retain the shared game data. Adjust version fallback handling, platform-specific installation, desktop metadata, and dependencies for the new release.

Assisted-by: Codex (gpt-6-luna)
---
 .../neverball/curl-multi-serialization.patch  |  16 +++
 pkgs/by-name/ne/neverball/package.nix         | 124 +++++++++++-------
 2 files changed, 92 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ne/neverball/curl-multi-serialization.patch

diff --git a/pkgs/by-name/ne/neverball/curl-multi-serialization.patch b/pkgs/by-name/ne/neverball/curl-multi-serialization.patch
new file mode 100644
index 000000000000..9fe50a389be8
--- /dev/null
+++ b/pkgs/by-name/ne/neverball/curl-multi-serialization.patch
@@ -0,0 +1,16 @@
+--- a/share/fetch_curl.c
++++ b/share/fetch_curl.c
+@@ -445,3 +445,4 @@
+         CURLMcode code;
+-
++        /* Serialize access to the multi handle with fetch_url(). */
++        SDL_LockMutex(fetch_mutex);
+         code = curl_multi_poll(multi_handle, NULL, 0u, 1000 / 30, NULL);
+@@ -450,3 +451,2 @@
+         {
+-            SDL_LockMutex(fetch_mutex);
+             fetch_step();
+@@ -457,2 +457,3 @@
+             log_printf("libcurl poll failure: %s\n", curl_multi_strerror(code));
++            SDL_UnlockMutex(fetch_mutex);
+             SDL_AtomicSet(&fetch_thread_running, 0);
diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
index 8391bf1a590f..0d7bc0c67af8 100644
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
@@ -12,31 +11,34 @@
   libvorbis,
   gettext,
   physfs,
+  curl,
   iconv,
   makeBinaryWrapper,
+  copyDesktopItems,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neverball";
-  version = "1.6.0";
-  src = fetchurl {
-    url = "https://neverball.org/neverball-${finalAttrs.version}.tar.gz";
-    sha256 = "184gm36c6p6vaa6gwrfzmfh86klhnb03pl40ahsjsvprlk667zkk";
+  version = "1.7.0-alpha.3";
+
+  src = fetchFromGitHub {
+    owner = "Neverball";
+    repo = "neverball";
+    tag = "neverball-${finalAttrs.version}";
+    hash = "sha256-C6zXAQEjaiuo3v/ihvyXnJhK0kTPzC0sxLOgY9bFdgk=";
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
-    iconv
-    makeBinaryWrapper
-  ];
+  patches = [ ./curl-multi-serialization.patch ];
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      iconv
+      makeBinaryWrapper
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      copyDesktopItems
+    ];
+
   buildInputs = [
     libpng
     SDL2
@@ -46,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     gettext
     physfs
+    curl
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
@@ -54,21 +57,26 @@ stdenv.mkDerivation (finalAttrs: {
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
+    substituteInPlace Makefile --replace-fail '-lvorbisfile' '-lvorbisfile -liconv'
+
     for game in ball putt; do
       pushd macosx/xcode/''${game}_items/
-      substituteInPlace Info.plist --replace-fail '1.5.3' "$version"
-      iconv -f UTF-16LE -t UTF-8 English.lproj/InfoPlist.strings > English.lproj/InfoPlist.strings.tmp
-      substituteInPlace English.lproj/InfoPlist.strings.tmp --replace-fail '1.5.3' "$version" --replace-fail '2002-2009' '2002-2014'
-      iconv -f UTF-8 -t UTF-16LE English.lproj/InfoPlist.strings.tmp > English.lproj/InfoPlist.strings
-      rm English.lproj/InfoPlist.strings.tmp
+        substituteInPlace Info.plist --replace-fail '1.5.3' "$version"
+        iconv -f UTF-16LE -t UTF-8 English.lproj/InfoPlist.strings > English.lproj/InfoPlist.strings.tmp
+
+        substituteInPlace English.lproj/InfoPlist.strings.tmp --replace-fail '1.5.3' "$version"
+        iconv -f UTF-8 -t UTF-16LE English.lproj/InfoPlist.strings.tmp > English.lproj/InfoPlist.strings
+
+        rm English.lproj/InfoPlist.strings.tmp
       popd
     done
   '';
@@ -77,26 +85,44 @@ stdenv.mkDerivation (finalAttrs: {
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
+      mkdir -p $out/Applications/Never{ball,putt}.app/Contents/{MacOS,Resources}
+
+      for game in ball putt; do
+        cp never$game $out/Applications/Never$game.app/Contents/MacOS/Never$game
+        makeWrapper $out/Applications/Never$game.app/Contents/MacOS/Never$game $out/bin/never$game
+        cp macosx/xcode/''${game}_items/Info.plist $out/Applications/Never$game.app/Contents/Info.plist
+        cp -r macosx/icons/never$game.icns macosx/xcode/''${game}_items/English.lproj $out/Applications/Never$game.app/Contents/Resources/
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
+      install -Dm644 dist/neverball.appdata.xml $out/share/metainfo/neverball.metainfo.xml
+    ''}
+
+    install -Dm644 dist/neverball.6 $out/share/man/man6/neverball.6
+    install -Dm644 dist/neverputt.6 $out/share/man/man6/neverputt.6
+    install -Dm644 dist/mapc.1 $out/share/man/man1/mapc.1
+
+    runHook postInstall
   '';
 
   enableParallelBuilding = true;
@@ -104,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://neverball.org/";
     description = "Tilt the floor to roll a ball";
+    changelog = "https://github.com/Neverball/neverball/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       gpl2Plus
       ijg
@@ -115,5 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
       philocalyst
     ];
     platforms = with lib.platforms; linux ++ darwin;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 })
