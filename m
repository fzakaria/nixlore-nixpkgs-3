From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] circuit-artist: add darwin support
Date: Tue, 15 Dec 2026 12:43:36 +0000
Message-ID: <602756.patch.696d8bd2c297@nixpkgs.nixlore.dev>
In-Reply-To: <602756@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756/commits/696d8bd2c2971871f5e9f2ceaeca065d3802b7fb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215124336.JDiTkDpR0gyjudNy-KujTzY20pTr_rcqV5JlrDcw578@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ci/circuit-artist/package.nix | 37 +++++++++++++++++-----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
index e45193cd6458..81b18db2f4bf 100644
--- a/pkgs/by-name/ci/circuit-artist/package.nix
+++ b/pkgs/by-name/ci/circuit-artist/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   rapidjson,
   buildPackages,
+  makeShellWrapper,
   makeDesktopItem,
   copyDesktopItems,
   unstableGitUpdater,
@@ -28,26 +29,39 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
     # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
     (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
     copyDesktopItems
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeShellWrapper ];
 
   buildInputs = [ rapidjson ];
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "MACOS_BUNDLE" true)
+  ];
+
   installPhase = ''
     runHook preInstall
 
     cd ..
 
-    install -Dm755 -T "./build/ca" "$out/bin/circuit-artist"
     install -Dm755 -T "./build/ca_cli" "$out/bin/circuit-artist-cli"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 -T "./build/ca" "$out/bin/circuit-artist"
 
     install -Dm444 -T "./assets/imgs/icon2.png" "$out/share/icons/hicolor/16x16/apps/circuit-artist.png"
     install -Dm444 -T "./assets/imgs/icon32.png" "$out/share/icons/hicolor/32x32/apps/circuit-artist.png"
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    mv "./build/ca.app" "$out/Applications/Circuit Artist.app"
+  ''
+  + ''
     mkdir -p "$out/share/circuit-artist"
     mv "./assets" "$out/share/circuit-artist"
 
@@ -58,12 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
 
   postFixup = ''
-    wrapProgram "$out/bin/circuit-artist" \
-      "''${gappsWrapperArgs[@]}" \
-      --run "export CA_ASSET_DIR=\''${CA_ASSET_DIR:-"$out/share/circuit-artist/assets"}" \
+    caWrapperArgs=(
+      --run "export CA_ASSET_DIR=\''${CA_ASSET_DIR:-"$out/share/circuit-artist/assets"}"
       --run 'export CA_DATA_DIR=''${CA_DATA_DIR:-''${XDG_DATA_HOME:-~/.local/share}/circuit-artist}'
+    )
     wrapProgram "$out/bin/circuit-artist-cli" \
       --set-default CA_ASSET_DIR "$out/share/circuit-artist/assets"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram "$out/bin/circuit-artist" "''${gappsWrapperArgs[@]}" "''${caWrapperArgs[@]}"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapProgram "$out/Applications/Circuit Artist.app/Contents/MacOS/ca" "''${caWrapperArgs[@]}"
+    ln -s "$out/Applications/Circuit Artist.app/Contents/MacOS/ca" "$out/bin/circuit-artist"
   '';
 
   desktopItems = [
@@ -85,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Digital circuit drawing and simulation game";
     homepage = "https://github.com/lets-all-be-stupid-forever/circuit-artist";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ _0xAdk ];
   };
 })
