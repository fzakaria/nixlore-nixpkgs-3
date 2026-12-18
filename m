From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 8.36.0 -> 8.38.0
Date: Fri, 18 Dec 2026 18:42:28 +0000
Message-ID: <604346.patch.7ecafb70a7f4@nixpkgs.nixlore.dev>
In-Reply-To: <604346@nixpkgs.nixlore.dev>
References: <604346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604346/commits/7ecafb70a7f483afb6826bca88b724e39d79ac60
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable __structuredAttrs and strictDeps, and fix license metadata

Assisted-by: Codex (GPT-6.3-Astra)
(cherry picked from commit 65b5946533b1e4062c713c2b9c3ba691cf4d32ec)
---
 .../si/signal-desktop/libsignal-node.nix      | 38 +++++++----------
 pkgs/by-name/si/signal-desktop/package.nix    | 42 +++++++++----------
 .../replace-apple-emoji-with-noto-emoji.patch | 22 ++++------
 pkgs/by-name/si/signal-desktop/ringrtc.nix    |  8 ++--
 .../si/signal-desktop/signal-sqlcipher.nix    | 12 +++---
 pkgs/by-name/si/signal-desktop/update.sh      |  3 --
 .../si/signal-desktop/webrtc-sources.json     |  8 ++--
 pkgs/by-name/si/signal-desktop/webrtc.nix     |  3 ++
 8 files changed, 64 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
index af9f6fb63dc3..37267b8e390b 100644
--- a/pkgs/by-name/si/signal-desktop/libsignal-node.nix
+++ b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchNpmDeps,
-  npmHooks,
   protobuf,
   clang,
   gitMinimal,
@@ -11,55 +9,46 @@
   boringssl,
   fetchFromGitHub,
   python3,
-  nodejs,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-node";
-  version = "0.106.2";
+  version = "0.108.8";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r26OLvxgLqF6v3BZOQqTMCmZUiugPMjooLJZ3x9cNdE=";
+    hash = "sha256-U05q3soqpCF3VfqY9h7UN/PugtWuGOaE8852/UUrFIQ=";
   };
 
-  cargoHash = "sha256-h8ltw6YaoRA5LN/s2m3/AD9bYUCQy4Nf8kOpEfGlH+U=";
-
-  npmRoot = "node";
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-npm-deps";
-    inherit (finalAttrs) version src;
-    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-s/N6bPvabtBc8NNKHdK4fzv2bXtBMTXUUISYAjiA0Uk=";
-  };
+  cargoHash = "sha256-KJEO3vDi4W+vdw4Ebw3ebzQpKSxO/chi7aIhdqMam6g=";
 
   nativeBuildInputs = [
     python3
     protobuf
-    nodejs
     clang
     gitMinimal
     cmake
-    npmHooks.npmConfigHook
     rustPlatform.bindgenHook
   ];
 
   env = {
+    # Used by the macOS linker to set the library version.
+    npm_package_version = finalAttrs.version;
     BORING_BSSL_INCLUDE_PATH = "${boringssl.dev}/include";
     BORING_BSSL_PATH = boringssl;
     NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
   };
 
   patches = [
-    # This is used to strip absolute paths of dependencies to avoid leaking info about build machine. Nix builders
-    # already solve this problem by chrooting os this is not needed.
+    # The path remapper scans ~/.cargo/registry/src, which is missing with vendored crates.
     ./dont-strip-absolute-paths.patch
   ];
   postPatch = ''
     substituteInPlace node/build_node_bridge.py \
-      --replace-fail "'prebuilds'" "'$out/lib'" \
-      --replace-fail "objcopy = shutil.which('%s-linux-gnu-objcopy' % cargo_target.split('-')[0]) or 'objcopy'" \
+      --replace-fail "objcopy = shutil.which(f'{cargo_arch}-linux-gnu-objcopy') or 'objcopy'" \
                      "objcopy = os.getenv('OBJCOPY', 'objcopy')"
   ''
   + lib.optionalString boringssl.passthru.isShared ''
@@ -72,11 +61,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook preBuild
 
     pushd node
-    npm run build -- --copy-to-prebuilds --node-arch ${stdenv.hostPlatform.node.arch}
+    python3 build_node_bridge.py --node-arch ${stdenv.hostPlatform.node.arch}
     popd
 
     runHook postBuild
   '';
 
-  dontCargoInstall = true;
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp -r node/platform/${stdenv.hostPlatform.node.platform}/prebuilds "$out/lib"
+    runHook postInstall
+  '';
 })
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 69b6b4d3991f..f4d37275d345 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -37,7 +37,7 @@ let
   pnpm = pnpm_11;
   electron = electron_45;
 
-  libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
+  libsignal-node = callPackage ./libsignal-node.nix { };
   signal-sqlcipher = callPackage ./signal-sqlcipher.nix {
     pnpm = pnpm_10_latest;
     inherit (rustPackages_1_97) cargo rustPlatform;
@@ -47,14 +47,14 @@ let
   webrtc = callPackage ./webrtc.nix { ringrtcSrc = ringrtc.src; };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
-  version = "8.36.0";
+  version = "8.38.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-DH5VuHCSlDfS+tnjx5nWmm6FAttEhli2Yf+ODk+XYTE=";
-    # Emoji font files will be added in `postFetch` if `withAppleEmojis` is enabled. They
+    hash = "sha256-s0xowRIj8GM3EqHND8hAzFxCeg9wrtSontS40pS1cYQ=";
+    # Emoji font files will be added in `postPatch` if `withAppleEmojis` is enabled. They
     # are fetched separately below.
     postFetch = ''
       rm $out/fonts/emoji.woff2
@@ -89,7 +89,7 @@ let
         pnpm config set fetch-timeout 300000
       '';
       fetcherVersion = 5;
-      hash = "sha256-NjEgZ8dXMBS6pWmUBq2j8MaxAZreB1Fs8CYs1p3zAls=";
+      hash = "sha256-ZSYTGYP3MQJZU2WrVXreXriTQKNGj1pQw9JpwEPjFGA=";
     };
 
     nativeBuildInputs = [
@@ -186,18 +186,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      patches
-      ;
+    inherit (finalAttrs) pname version src;
     inherit pnpm;
     prePnpmInstall = ''
       pnpm config set fetch-timeout 300000
     '';
     fetcherVersion = 5;
-    hash = "sha256-NjEgZ8dXMBS6pWmUBq2j8MaxAZreB1Fs8CYs1p3zAls=";
+    hash = "sha256-ZSYTGYP3MQJZU2WrVXreXriTQKNGj1pQw9JpwEPjFGA=";
   };
 
   env = {
@@ -205,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     SIGNAL_ENV = "production";
     # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
     # We set the source-changed date to match the corresponding upstream release date.
-    SOURCE_DATE_EPOCH = 1795099114;
+    SOURCE_DATE_EPOCH = 1796940474;
   }
   // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
     # Test Node's legacy async-context implementation for the Rolldown
@@ -250,8 +245,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'exports.default = require(`../../build/''${os.platform()}/libringrtc-''${process.arch}.node`);' \
                      'exports.default = require(`../../build/libringrtc.node`);'
 
-    rm -r node_modules/@signalapp/libsignal-client/prebuilds
-    cp -r ${libsignal-node}/lib node_modules/@signalapp/libsignal-client/prebuilds
+    # Follow pnpm's symlink to find the platform package next to libsignal-client.
+    libsignalDir=$(dirname "$(realpath node_modules/@signalapp/libsignal-client)")/libsignal-client-${stdenv.hostPlatform.node.platform}
+    rm -r "$libsignalDir/prebuilds"
+    cp -r ${libsignal-node}/lib "$libsignalDir/prebuilds"
 
     rm -r node_modules/@signalapp/sqlcipher
     cp -r ${signal-sqlcipher} node_modules/@signalapp/sqlcipher
@@ -370,12 +367,15 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://signal.org/";
     changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      agpl3Only
-
-      # Various npm packages
-      free
-    ];
+    license =
+      with lib.licenses;
+      AND (
+        [
+          agpl3Only
+          free # Various npm packages
+        ]
+        ++ lib.optional withAppleEmojis apple-emoji.meta.license
+      );
     maintainers = with lib.maintainers; [
       eclairevoyant
       iamanaws
diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
index 6e28651ce34d..294505ffa100 100644
--- a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
+++ b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
@@ -37,13 +37,13 @@ index d9f558cd4..45a42ecd1 100644
  
  $largeEmojiFont: 'asset:///optional-fonts/emoji-large.woff2';
 diff --git a/stylesheets/components/fun/FunEmoji.scss b/stylesheets/components/fun/FunEmoji.scss
-index bb1464cd6..efbeca91e 100644
+index 5a2ca606d..e5e2db22f 100644
 --- a/stylesheets/components/fun/FunEmoji.scss
 +++ b/stylesheets/components/fun/FunEmoji.scss
-@@ -8,14 +8,12 @@
- }
+@@ -9,14 +9,12 @@
  
  .FunStaticEmoji {
+   font-family: 'Signal Emoji Large', 'Signal Emoji Small', sans-serif;
 -  contain: strict;
    display: inline-flex;
    align-items: center;
@@ -55,8 +55,7 @@ index bb1464cd6..efbeca91e 100644
    vertical-align: top;
    letter-spacing: inherit;
    font-style: normal;
-@@ -25,16 +23,9 @@
-   color: hsl(from currentColor h s l / 100%);
+@@ -27,13 +25,7 @@
  }
  
  .FunStaticEmoji__Text {
@@ -68,19 +67,17 @@ index bb1464cd6..efbeca91e 100644
 -    padding-top: 0.5px;
 -  }
  }
--
- .FunStaticEmoji--Blot {
-   display: inline-flex;
-   margin-bottom: round(-0.4em + 3px, 1px);
-@@ -134,7 +123,6 @@ $inline-emoji-container-name: inline-emoji;
  
+ .FunStaticEmoji--Blot {
+@@ -137,7 +129,6 @@ $inline-emoji-container-name: inline-emoji;
  .FunInlineEmoji {
+   font-family: 'Signal Emoji Large', 'Signal Emoji Small', sans-serif;
    z-index: 0;
 -  contain: strict;
    container: $inline-emoji-container-name / inline-size;
    display: inline-block;
    flex: none;
-@@ -143,8 +131,7 @@ $inline-emoji-container-name: inline-emoji;
+@@ -146,8 +137,7 @@ $inline-emoji-container-name: inline-emoji;
    font-size: var(--fun-inline-emoji-size, round(1.4em, 1px));
    line-height: var(--fun-inline-emoji-size, round(1em, 1px));
    letter-spacing: inherit;
@@ -90,8 +87,7 @@ index bb1464cd6..efbeca91e 100644
    font-style: normal;
    color: hsl(from currentColor h s l / 100%);
  }
-@@ -170,27 +157,7 @@ $inline-emoji-container-name: inline-emoji;
-   // Inline-block so copying multiple emoji does not insert newlines around
+@@ -173,26 +163,6 @@ $inline-emoji-container-name: inline-emoji;
    // each one in the clipboard plain-text serialization.
    display: inline-block;
    font-variant-emoji: emoji;
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index f9c35e7cf6f2..bf4fa4a9e62c 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -19,16 +19,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
-  version = "2.74.0";
+  version = "2.76.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "ringrtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-47LN/FRUL9mque3JtAzht2W7cm6ZTyNausFHOSQycrk=";
+    hash = "sha256-HbnPX37zyO2+OJAcOMNVzw7Jbmu2atc9dQGWtgGSRGQ=";
   };
 
-  cargoHash = "sha256-KfmDFgdmLlKh5awSrlJwwtlolMHed0WX70Q6aScJ6U8=";
+  cargoHash = "sha256-/G2HvDH7cdeIRfjbFzo4OXYKNlxXmV+enVj58TJHt8U=";
 
   preConfigure = ''
     # Check for matching webrtc version
diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
index 1dff2797e279..4f6782c0bbda 100644
--- a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -79,12 +79,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast N-API-based Node.js addon wrapping sqlcipher and FTS5 segmenting APIs";
     homepage = "https://github.com/signalapp/node-sqlcipher/tree/main";
-    license = with lib.licenses; [
-      agpl3Only
-
-      # deps/sqlcipher
-      bsd3
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        agpl3Only
+        bsd3 # deps/sqlcipher
+      ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
index 3b2c4d005e77..4fc0f7391522 100755
--- a/pkgs/by-name/si/signal-desktop/update.sh
+++ b/pkgs/by-name/si/signal-desktop/update.sh
@@ -41,9 +41,6 @@ update-source-version signal-desktop.libsignal-node \
 update-source-version signal-desktop.libsignal-node \
   --ignore-same-version \
   --source-key=cargoDeps.vendorStaging
-update-source-version signal-desktop.libsignal-node \
-  --ignore-same-version \
-  --source-key=npmDeps
 
 update-source-version signal-desktop.signal-sqlcipher \
   "$signalSqlcipherVersion"
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
index a77bd5a2384b..c662c9734638 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc-sources.json
+++ b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
@@ -1,10 +1,10 @@
 {
     "src": {
         "args": {
-            "hash": "sha256-Fn0X3VOrx9xsLMP10WvcBZKiWg0p4i4S505M/6jxwp0=",
+            "hash": "sha256-t0xzvQXUHNd3uMiN341QAVXF87waKTRCOFVYQnqxfAs=",
             "owner": "signalapp",
             "repo": "webrtc",
-            "tag": "8037b"
+            "tag": "8037f"
         },
         "fetcher": "fetchFromGitHub"
     },
@@ -499,8 +499,8 @@
     },
     "src/tools": {
         "args": {
-            "hash": "sha256-MPSwuHgpxf9NczeGSlpnI1+RxIMLSosZU5n2akxIDTM=",
-            "rev": "b4235c8a2ce2b9daf74657dbd3b869d23235e87a",
+            "hash": "sha256-xwC1raxrMaGWo/qN9fUyfN8SJd/rCSllN5oDi83xu8o=",
+            "rev": "cb56cfe8ee79eb6941be2be94b34bb222ff1b68f",
             "url": "https://chromium.googlesource.com/chromium/src/tools"
         },
         "fetcher": "fetchFromGitiles"
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 2b7f57e218b2..2afc255d1fcc 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "signal-webrtc";
   version = finalAttrs.gclientDeps."src".path.tag;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   gclientDeps = gclient2nix.importGclientDeps ./webrtc-sources.json;
   sourceRoot = "src";
 
