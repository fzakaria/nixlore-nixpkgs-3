From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neverball: 1.7.0-alpha.3 -> 2026.1-alpha.2
Date: Mon, 18 May 2026 22:51:00 +0000
Message-ID: <521749.patch.4c3c9e9ca61f@nixpkgs.nixlore.dev>
In-Reply-To: <521749@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749/commits/4c3c9e9ca61f2b6fb662a65478c697151e388fd6
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address review request to update to the latest upstream tag.

- Drop curl-multi-serialization.patch: upstream rewrote the fetch thread
  locking (fetch_curl_mutex / fetch_sync_mutex with curl_multi_wakeup),
  which fixes the same race.
- Add pkg-config to nativeBuildInputs: the Makefile now resolves libjpeg
  via pkg-config, which was missing on Darwin and broke linking.
- Darwin: upstream moved the bundle assets to dist/macos/ and replaced
  the per-game Info.plist/InfoPlist.strings with a Info.plist.in template.
  Build the Neverball.app and Neverputt.app bundles from that template.
- Linux: AppData file was renamed to dist/neverball.metainfo.xml.

Co-Authored-By: Claude Haiku 5.5 <noreply@anthropic.com>
---
 .../neverball/curl-multi-serialization.patch  | 16 ------
 pkgs/by-name/ne/neverball/package.nix         | 56 +++++++++----------
 2 files changed, 25 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/ne/neverball/curl-multi-serialization.patch

diff --git a/pkgs/by-name/ne/neverball/curl-multi-serialization.patch b/pkgs/by-name/ne/neverball/curl-multi-serialization.patch
deleted file mode 100644
index 9fe50a389be8..000000000000
--- a/pkgs/by-name/ne/neverball/curl-multi-serialization.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- a/share/fetch_curl.c
-+++ b/share/fetch_curl.c
-@@ -445,3 +445,4 @@
-         CURLMcode code;
--
-+        /* Serialize access to the multi handle with fetch_url(). */
-+        SDL_LockMutex(fetch_mutex);
-         code = curl_multi_poll(multi_handle, NULL, 0u, 1000 / 30, NULL);
-@@ -450,3 +451,2 @@
-         {
--            SDL_LockMutex(fetch_mutex);
-             fetch_step();
-@@ -457,2 +457,3 @@
-             log_printf("libcurl poll failure: %s\n", curl_multi_strerror(code));
-+            SDL_UnlockMutex(fetch_mutex);
-             SDL_AtomicSet(&fetch_thread_running, 0);
diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
index 0d7bc0c67af8..8342f419e130 100644
--- a/pkgs/by-name/ne/neverball/package.nix
+++ b/pkgs/by-name/ne/neverball/package.nix
@@ -15,29 +15,30 @@
   iconv,
   makeBinaryWrapper,
   copyDesktopItems,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neverball";
-  version = "1.7.0-alpha.3";
+  version = "2026.1-alpha.2";
 
   src = fetchFromGitHub {
     owner = "Neverball";
     repo = "neverball";
     tag = "neverball-${finalAttrs.version}";
-    hash = "sha256-C6zXAQEjaiuo3v/ihvyXnJhK0kTPzC0sxLOgY9bFdgk=";
+    hash = "sha256-cj0a5/n+6mVC2SnzVnYS4Tr3fAqWpqBAlveP0Woie+Y=";
   };
 
-  patches = [ ./curl-multi-serialization.patch ];
-
-  nativeBuildInputs =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      iconv
-      makeBinaryWrapper
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      copyDesktopItems
-    ];
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    iconv
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+  ];
 
   buildInputs = [
     libpng
@@ -67,18 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace Makefile --replace-fail '-lvorbisfile' '-lvorbisfile -liconv'
-
-    for game in ball putt; do
-      pushd macosx/xcode/''${game}_items/
-        substituteInPlace Info.plist --replace-fail '1.5.3' "$version"
-        iconv -f UTF-16LE -t UTF-8 English.lproj/InfoPlist.strings > English.lproj/InfoPlist.strings.tmp
-
-        substituteInPlace English.lproj/InfoPlist.strings.tmp --replace-fail '1.5.3' "$version"
-        iconv -f UTF-8 -t UTF-16LE English.lproj/InfoPlist.strings.tmp > English.lproj/InfoPlist.strings
-
-        rm English.lproj/InfoPlist.strings.tmp
-      popd
-    done
   '';
 
   # The map generation code requires a writable HOME
@@ -91,13 +80,18 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R data locale $out/share/neverball
 
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications/Never{ball,putt}.app/Contents/{MacOS,Resources}
-
       for game in ball putt; do
-        cp never$game $out/Applications/Never$game.app/Contents/MacOS/Never$game
-        makeWrapper $out/Applications/Never$game.app/Contents/MacOS/Never$game $out/bin/never$game
-        cp macosx/xcode/''${game}_items/Info.plist $out/Applications/Never$game.app/Contents/Info.plist
-        cp -r macosx/icons/never$game.icns macosx/xcode/''${game}_items/English.lproj $out/Applications/Never$game.app/Contents/Resources/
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
       done
     ''}
 
@@ -115,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
             $out/share/icons/hicolor/''${size}x''${size}/apps/neverputt.png
       done
 
-      install -Dm644 dist/neverball.appdata.xml $out/share/metainfo/neverball.metainfo.xml
+      install -Dm644 dist/neverball.metainfo.xml $out/share/metainfo/neverball.metainfo.xml
     ''}
 
     install -Dm644 dist/neverball.6 $out/share/man/man6/neverball.6
