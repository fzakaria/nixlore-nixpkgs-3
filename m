From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] circuit-artist: install ca_cli as circuit-artist-cli
Date: Tue, 15 Dec 2026 12:43:35 +0000
Message-ID: <602756.patch.b0224b5f005c@nixpkgs.nixlore.dev>
In-Reply-To: <602756@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756/commits/b0224b5f005c4fcca8aff49c14a3ac77cdd701f0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215124335.Kt90ZEsdCQZRkkWWwEDqllR9L1B_naSIyTNuPb9K75o@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ci/circuit-artist/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
index c55152e55435..e45193cd6458 100644
--- a/pkgs/by-name/ci/circuit-artist/package.nix
+++ b/pkgs/by-name/ci/circuit-artist/package.nix
@@ -37,19 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ rapidjson ];
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --run "export CA_ASSET_DIR=\''${CA_ASSET_DIR:-"$out/share/circuit-artist/assets"}"
-      --run 'export CA_DATA_DIR=''${CA_DATA_DIR:-''${XDG_DATA_HOME:-~/.local/share}/circuit-artist}'
-    )
-  '';
-
   installPhase = ''
     runHook preInstall
 
     cd ..
 
     install -Dm755 -T "./build/ca" "$out/bin/circuit-artist"
+    install -Dm755 -T "./build/ca_cli" "$out/bin/circuit-artist-cli"
 
     install -Dm444 -T "./assets/imgs/icon2.png" "$out/share/icons/hicolor/16x16/apps/circuit-artist.png"
     install -Dm444 -T "./assets/imgs/icon32.png" "$out/share/icons/hicolor/32x32/apps/circuit-artist.png"
@@ -60,6 +54,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # The CLI keeps its own data dir default (a temp dir), so wrap each binary
+  dontWrapGApps = true;
+
+  postFixup = ''
+    wrapProgram "$out/bin/circuit-artist" \
+      "''${gappsWrapperArgs[@]}" \
+      --run "export CA_ASSET_DIR=\''${CA_ASSET_DIR:-"$out/share/circuit-artist/assets"}" \
+      --run 'export CA_DATA_DIR=''${CA_DATA_DIR:-''${XDG_DATA_HOME:-~/.local/share}/circuit-artist}'
+    wrapProgram "$out/bin/circuit-artist-cli" \
+      --set-default CA_ASSET_DIR "$out/share/circuit-artist/assets"
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "circuit-artist";
