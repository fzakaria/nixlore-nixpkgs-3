From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 8.38.0 -> 8.39.3
Date: Mon, 21 Dec 2026 17:02:12 +0000
Message-ID: <605615.patch.b98c689a5340@nixpkgs.nixlore.dev>
In-Reply-To: <605615@nixpkgs.nixlore.dev>
References: <605615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605615/commits/b98c689a53404742d541cd2ddd8d0d86516e0adf
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f882966f787dbd837112dccb883393b97b97c0a7)
---
 .../signal-desktop/chromium-147-llvm-22.patch |  2 --
 .../signal-desktop/chromium-153-llvm-22.patch |  2 --
 .../dont-strip-absolute-paths.patch           |  6 ++--
 .../force-60-days-expiration.patch            | 26 +++++++++++++++++
 .../force-90-days-expiration.patch            | 28 -------------------
 .../guard-clang-only-warning-flags.patch      |  2 --
 .../si/signal-desktop/libsignal-node.nix      |  6 ++--
 pkgs/by-name/si/signal-desktop/package.nix    | 22 +++++++--------
 .../replace-apple-emoji-with-noto-emoji.patch | 26 +++++------------
 pkgs/by-name/si/signal-desktop/ringrtc.nix    |  6 ++--
 .../si/signal-desktop/signal-sqlcipher.nix    |  4 +--
 .../si/signal-desktop/webrtc-sources.json     |  4 +--
 12 files changed, 56 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/si/signal-desktop/force-60-days-expiration.patch
 delete mode 100644 pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch

diff --git a/pkgs/by-name/si/signal-desktop/chromium-147-llvm-22.patch b/pkgs/by-name/si/signal-desktop/chromium-147-llvm-22.patch
index 1d79abd77e10..031b0d17d711 100644
--- a/pkgs/by-name/si/signal-desktop/chromium-147-llvm-22.patch
+++ b/pkgs/by-name/si/signal-desktop/chromium-147-llvm-22.patch
@@ -1,5 +1,3 @@
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index c092446fa0715351f72913fd449c8dddb855a10f..83670b496575a85ecb02a4671c0287fd0e052c5a 100644
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
 @@ -616,7 +616,7 @@ config("compiler") {
diff --git a/pkgs/by-name/si/signal-desktop/chromium-153-llvm-22.patch b/pkgs/by-name/si/signal-desktop/chromium-153-llvm-22.patch
index 41caa79a972f..57757badafd4 100644
--- a/pkgs/by-name/si/signal-desktop/chromium-153-llvm-22.patch
+++ b/pkgs/by-name/si/signal-desktop/chromium-153-llvm-22.patch
@@ -1,5 +1,3 @@
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 8153e68ce90a14613f268f5c950c7e020e29aa2f..5d27ffb088590944302577a3f154ecf4d15606bf 100644
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
 @@ -590,7 +590,7 @@ config("compiler") {
diff --git a/pkgs/by-name/si/signal-desktop/dont-strip-absolute-paths.patch b/pkgs/by-name/si/signal-desktop/dont-strip-absolute-paths.patch
index be8dc8995758..25981932400f 100644
--- a/pkgs/by-name/si/signal-desktop/dont-strip-absolute-paths.patch
+++ b/pkgs/by-name/si/signal-desktop/dont-strip-absolute-paths.patch
@@ -1,8 +1,6 @@
-diff --git a/node/build_node_bridge.py b/node/build_node_bridge.py
-index 82f96eef..95261d53 100755
 --- a/node/build_node_bridge.py
 +++ b/node/build_node_bridge.py
-@@ -156,9 +156,6 @@ def main(args: Optional[List[str]] = None) -> int:
+@@ -204,9 +204,6 @@ def main(args: Optional[List[str]] = None) -> int:
      # Work around CMake bug introduced in cmake-rs v1.49.0
      # https://github.com/rust-lang/cmake-rs/pull/158#issuecomment-1544782070
      cargo_env['CMAKE_ARGS'] = '-DCMAKE_SYSTEM_NAME='
@@ -11,4 +9,4 @@ index 82f96eef..95261d53 100755
 -        cargo_env['RUSTFLAGS'] += f' --remap-path-prefix {path}='
  
      # If set (below), will post-process the build library using this instead of just `cp`-ing it.
-     objcopy = None
\ No newline at end of file
+     objcopy = None
diff --git a/pkgs/by-name/si/signal-desktop/force-60-days-expiration.patch b/pkgs/by-name/si/signal-desktop/force-60-days-expiration.patch
new file mode 100644
index 000000000000..4156470a93b1
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/force-60-days-expiration.patch
@@ -0,0 +1,26 @@
+--- a/scripts/get-expire-time.mts
++++ b/scripts/get-expire-time.mts
+@@ -17,9 +17,7 @@
+ const UPDATABLE_BUILD_VALID_DURATION = 60 * DAY;
+ const NOT_UPDATABLE_BUILD_VALID_DURATION = 30 * DAY;
+ 
+-const validDuration = isNotUpdatable
+-  ? NOT_UPDATABLE_BUILD_VALID_DURATION
+-  : UPDATABLE_BUILD_VALID_DURATION;
++const validDuration = 60 * DAY;
+ const buildExpiration = buildCreation + validDuration;
+ 
+ const localProductionPath = join(
+--- a/ts/util/buildExpiration.std.ts
++++ b/ts/util/buildExpiration.std.ts
+@@ -72,9 +72,7 @@
+     return true;
+   }
+ 
+-  const expirationMs = autoDownloadUpdate
+-    ? UPDATABLE_BUILD_VALID_DURATION
+-    : NO_AUTO_DOWNLOAD_VALID_DURATION;
++  const expirationMs = 60 * DAY;
+ 
+   const safeExpirationMs = expirationMs + DAY;
+ 
diff --git a/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch b/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch
deleted file mode 100644
index 130da2bcac59..000000000000
--- a/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/scripts/get-expire-time.mjs b/scripts/get-expire-time.mjs
-index 8c520ba5b..f23c32e35 100644
---- a/scripts/get-expire-time.mjs
-+++ b/scripts/get-expire-time.mjs
-@@ -19,7 +19,7 @@ const isNotUpdatable = !parseVersion(packageJson.version).isUpdatable;
- 
- // NB: Build expirations are also determined via users' auto-update settings; see
- // getExpirationTimestamp
--const validDuration = isNotUpdatable ? DAY * 30 : DAY * 90;
-+const validDuration = DAY * 90;
- const buildExpiration = buildCreation + validDuration;
- 
- const localProductionPath = join(
-diff --git a/ts/util/buildExpiration.std.ts b/ts/util/buildExpiration.std.ts
-index c2ac24c6d..65260f8bd 100644
---- a/ts/util/buildExpiration.std.ts
-+++ b/ts/util/buildExpiration.std.ts
-@@ -70,9 +70,7 @@ export function hasBuildExpired({
-     return true;
-   }
- 
--  const safeExpirationMs = autoDownloadUpdate
--    ? NINETY_ONE_DAYS
--    : THIRTY_ONE_DAYS;
-+  const safeExpirationMs = NINETY_ONE_DAYS;
- 
-   const buildExpirationDuration = buildExpirationTimestamp - now;
-   const tooFarIntoFuture = buildExpirationDuration > safeExpirationMs;
diff --git a/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch b/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch
index 6d78b56042b8..86e530ab1320 100644
--- a/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch
+++ b/pkgs/by-name/si/signal-desktop/guard-clang-only-warning-flags.patch
@@ -1,5 +1,3 @@
-diff --git a/ringrtc/rffi/BUILD.gn b/ringrtc/rffi/BUILD.gn
-index 0419237ad109deb88a2d73afd3e7db72da51d05e..4bca6ecb323a10bbbc4cafa3660d6548660e23a5 100644
 --- a/ringrtc/rffi/BUILD.gn
 +++ b/ringrtc/rffi/BUILD.gn
 @@ -25,11 +25,14 @@
diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
index 37267b8e390b..21dae8727dd8 100644
--- a/pkgs/by-name/si/signal-desktop/libsignal-node.nix
+++ b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
@@ -12,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-node";
-  version = "0.108.8";
+  version = "0.109.3";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U05q3soqpCF3VfqY9h7UN/PugtWuGOaE8852/UUrFIQ=";
+    hash = "sha256-m7gul7wLD0pD+zniaFJPDhAj3LAe7UIejWrGGlJD4HQ=";
   };
 
-  cargoHash = "sha256-KJEO3vDi4W+vdw4Ebw3ebzQpKSxO/chi7aIhdqMam6g=";
+  cargoHash = "sha256-3zwL5rewR8bUwlEcqOPiOCgSW13AmLWrfr8rrvMyM6E=";
 
   nativeBuildInputs = [
     python3
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index f4d37275d345..e7f82ddc8089 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -47,13 +47,13 @@ let
   webrtc = callPackage ./webrtc.nix { ringrtcSrc = ringrtc.src; };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
-  version = "8.38.0";
+  version = "8.39.3";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-s0xowRIj8GM3EqHND8hAzFxCeg9wrtSontS40pS1cYQ=";
+    hash = "sha256-cyO296CQDQAP/7hOLC5UJ139wjB+haUpWOpq47Xdaw0=";
     # Emoji font files will be added in `postPatch` if `withAppleEmojis` is enabled. They
     # are fetched separately below.
     postFetch = ''
@@ -89,7 +89,7 @@ let
         pnpm config set fetch-timeout 300000
       '';
       fetcherVersion = 5;
-      hash = "sha256-ZSYTGYP3MQJZU2WrVXreXriTQKNGj1pQw9JpwEPjFGA=";
+      hash = "sha256-kZkoqIhbYBtz1iZJ9iMrC6xwOsgXn7Z2PHbBujsNesI=";
     };
 
     nativeBuildInputs = [
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    ./force-90-days-expiration.patch
+    ./force-60-days-expiration.patch
   ]
   ++ lib.optional (!withAppleEmojis) (
     # Signal ships the Apple emoji set without a licence and upstream
@@ -175,11 +175,11 @@ stdenv.mkDerivation (finalAttrs: {
     # language-pack postprocessing), and they expect a different macOS
     # app layout than nixpkgs' Electron provides.
     substituteInPlace package.json \
-      --replace-fail '"artifactBuildCompleted": "scripts/artifact-build-completed.mjs",' "" \
-      --replace-fail '"afterSign": "scripts/after-sign.mjs",' "" \
-      --replace-fail '"afterPack": "scripts/after-pack.mjs",' "" \
-      --replace-fail '"sign": "scripts/sign-macos.mjs",' "" \
-      --replace-fail '"afterAllArtifactBuild": "scripts/after-all-artifact-build.mjs",' ""
+      --replace-fail '"artifactBuildCompleted": "scripts/artifact-build-completed.mts",' "" \
+      --replace-fail '"afterSign": "scripts/after-sign.mts",' "" \
+      --replace-fail '"afterPack": "scripts/after-pack.mts",' "" \
+      --replace-fail '"sign": "scripts/sign-macos.mts",' "" \
+      --replace-fail '"afterAllArtifactBuild": "scripts/after-all-artifact-build.mts",' ""
   ''
   + lib.optionalString withAppleEmojis ''
     cp ${apple-emoji} fonts/emoji.woff2
@@ -192,7 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpm config set fetch-timeout 300000
     '';
     fetcherVersion = 5;
-    hash = "sha256-ZSYTGYP3MQJZU2WrVXreXriTQKNGj1pQw9JpwEPjFGA=";
+    hash = "sha256-kZkoqIhbYBtz1iZJ9iMrC6xwOsgXn7Z2PHbBujsNesI=";
   };
 
   env = {
@@ -200,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     SIGNAL_ENV = "production";
     # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
     # We set the source-changed date to match the corresponding upstream release date.
-    SOURCE_DATE_EPOCH = 1796940474;
+    SOURCE_DATE_EPOCH = 1797634432;
   }
   // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
     # Test Node's legacy async-context implementation for the Rolldown
diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
index 294505ffa100..2f08a9388cc7 100644
--- a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
+++ b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
@@ -1,8 +1,6 @@
-diff --git a/app/AssetService.main.ts b/app/AssetService.main.ts
-index a4a21b5bb..3d5ab1eb0 100644
 --- a/app/AssetService.main.ts
 +++ b/app/AssetService.main.ts
-@@ -34,7 +34,2 @@ const OPTIONAL_ASSETS = new Map<string, string>([]);
+@@ -33,7 +33,2 @@ const OPTIONAL_ASSETS = new Map<string, string>([]);
  
 -if (!process.mas) {
 -  LOCAL_ASSETS.add('fonts/emoji.woff2');
@@ -10,11 +8,9 @@ index a4a21b5bb..3d5ab1eb0 100644
 -}
 -
  export class AssetService {
-diff --git a/app/protocol_filter.node.ts b/app/protocol_filter.node.ts
-index 17c68f0a4..4ed359de6 100644
 --- a/app/protocol_filter.node.ts
 +++ b/app/protocol_filter.node.ts
-@@ -68,6 +68,7 @@ export function _createFileHandler({
+@@ -72,6 +72,7 @@ export function _createFileHandler({
    const allowedRoots = [
      userDataPath,
      installPath,
@@ -22,8 +18,6 @@ index 17c68f0a4..4ed359de6 100644
      getAvatarsPath(userDataPath),
      getBadgesPath(userDataPath),
      getDraftPath(userDataPath),
-diff --git a/stylesheets/_fontfaces.scss b/stylesheets/_fontfaces.scss
-index d9f558cd4..45a42ecd1 100644
 --- a/stylesheets/_fontfaces.scss
 +++ b/stylesheets/_fontfaces.scss
 @@ -89,7 +89,8 @@ $protocol: 'asset://';
@@ -36,11 +30,9 @@ index d9f558cd4..45a42ecd1 100644
  }
  
  $largeEmojiFont: 'asset:///optional-fonts/emoji-large.woff2';
-diff --git a/stylesheets/components/fun/FunEmoji.scss b/stylesheets/components/fun/FunEmoji.scss
-index 5a2ca606d..e5e2db22f 100644
 --- a/stylesheets/components/fun/FunEmoji.scss
 +++ b/stylesheets/components/fun/FunEmoji.scss
-@@ -9,14 +9,12 @@
+@@ -9,13 +9,12 @@
  
  .FunStaticEmoji {
    font-family: 'Signal Emoji Large', 'Signal Emoji Small', sans-serif;
@@ -51,11 +43,10 @@ index 5a2ca606d..e5e2db22f 100644
    position: relative;
    z-index: 0;
    flex: none;
--  content-visibility: auto;
    vertical-align: top;
    letter-spacing: inherit;
    font-style: normal;
-@@ -27,13 +25,7 @@
+@@ -26,13 +25,7 @@
  }
  
  .FunStaticEmoji__Text {
@@ -69,7 +60,7 @@ index 5a2ca606d..e5e2db22f 100644
  }
  
  .FunStaticEmoji--Blot {
-@@ -137,7 +129,6 @@ $inline-emoji-container-name: inline-emoji;
+@@ -136,7 +129,6 @@ $inline-emoji-container-name: inline-emoji;
  .FunInlineEmoji {
    font-family: 'Signal Emoji Large', 'Signal Emoji Small', sans-serif;
    z-index: 0;
@@ -77,17 +68,16 @@ index 5a2ca606d..e5e2db22f 100644
    container: $inline-emoji-container-name / inline-size;
    display: inline-block;
    flex: none;
-@@ -146,8 +137,7 @@ $inline-emoji-container-name: inline-emoji;
+@@ -145,7 +137,7 @@ $inline-emoji-container-name: inline-emoji;
    font-size: var(--fun-inline-emoji-size, round(1.4em, 1px));
    line-height: var(--fun-inline-emoji-size, round(1em, 1px));
    letter-spacing: inherit;
--  content-visibility: auto;
 -  vertical-align: bottom;
 +  vertical-align: text-bottom;
    font-style: normal;
    color: hsl(from currentColor h s l / 100%);
  }
-@@ -173,26 +163,6 @@ $inline-emoji-container-name: inline-emoji;
+@@ -171,26 +163,6 @@ $inline-emoji-container-name: inline-emoji;
    // each one in the clipboard plain-text serialization.
    display: inline-block;
    font-variant-emoji: emoji;
@@ -114,8 +104,6 @@ index 5a2ca606d..e5e2db22f 100644
  }
  
  .FunInlineEmoji__Jumbo {
-diff --git a/ts/components/fun/FunEmoji.dom.tsx b/ts/components/fun/FunEmoji.dom.tsx
-index dd022bbc6..d517f3cb4 100644
 --- a/ts/components/fun/FunEmoji.dom.tsx
 +++ b/ts/components/fun/FunEmoji.dom.tsx
 @@ -21,12 +21,6 @@ function getEmojiJumboUrl(
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index bf4fa4a9e62c..d5432a84e90b 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -19,7 +19,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
-  version = "2.76.0";
+  version = "2.77.0";
 
   __structuredAttrs = true;
 
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "signalapp";
     repo = "ringrtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HbnPX37zyO2+OJAcOMNVzw7Jbmu2atc9dQGWtgGSRGQ=";
+    hash = "sha256-dLVoTDQtH6jRUpischaBBywkVnbIda8jwhITa8QAjIo=";
   };
 
-  cargoHash = "sha256-/G2HvDH7cdeIRfjbFzo4OXYKNlxXmV+enVj58TJHt8U=";
+  cargoHash = "sha256-NwpIhWAmUhn2MFoxbgZTc82q20rr/3zsC9t1QWbP/aU=";
 
   preConfigure = ''
     # Check for matching webrtc version
diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
index 4f6782c0bbda..e58916954425 100644
--- a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "node-sqlcipher";
-  version = "4.1.0";
+  version = "4.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "signalapp";
     repo = "node-sqlcipher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-llNSPeZG3gpajxdu+RAyoNhMQThhl9qPFdS9SfipYHs=";
+    hash = "sha256-7udA5KLFX+C1J1dshYJKCatj4Akz4iexGhCeCo/+q0Y=";
   };
 
   pnpmDeps = fetchPnpmDeps {
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
index c662c9734638..bf8ae576b4fb 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc-sources.json
+++ b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
@@ -1,10 +1,10 @@
 {
     "src": {
         "args": {
-            "hash": "sha256-t0xzvQXUHNd3uMiN341QAVXF87waKTRCOFVYQnqxfAs=",
+            "hash": "sha256-J2qSChJYRSSilC1XSGrhIkoH8NTqtx4MGY0sZypVAtA=",
             "owner": "signalapp",
             "repo": "webrtc",
-            "tag": "8037f"
+            "tag": "8037h"
         },
         "fetcher": "fetchFromGitHub"
     },
