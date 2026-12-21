From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devilutionx: add darwin support
Date: Mon, 21 Dec 2026 18:43:26 +0000
Message-ID: <605647.patch.d4e9e2cf5fb3@nixpkgs.nixlore.dev>
In-Reply-To: <605647@nixpkgs.nixlore.dev>
References: <605647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605647/commits/d4e9e2cf5fb3b6e05e2f487747c6f62e512ea68d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/de/devilutionx/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
index 7f37b1261e88..316ea87d6fab 100644
--- a/pkgs/by-name/de/devilutionx/package.nix
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -18,6 +18,7 @@
   libpng,
   libtiff,
   libwebp,
+  makeWrapper,
   smpq,
 }:
 
@@ -85,7 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gettext
     smpq # used to build devilutionx.mpq
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   buildInputs = [
     bzip2
@@ -102,15 +104,21 @@ stdenv.mkDerivation (finalAttrs: {
     simpleini
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/devilutionx.app $out/Applications/
+    makeWrapper $out/Applications/devilutionx.app/Contents/MacOS/devilutionx $out/bin/devilutionx
+  '';
+
   meta = {
     homepage = "https://github.com/diasurgical/devilutionX";
     description = "Diablo build for modern operating systems";
     mainProgram = "devilutionx";
-    longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution before executing the game.";
+    longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution on Linux or ~/Library/Application Support/diasurgical/devilution on macOS before executing the game.";
     license = lib.licenses.sustainableUse;
     maintainers = with lib.maintainers; [
       aanderse
     ];
-    platforms = with lib.platforms; linux ++ windows;
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
   };
 })
