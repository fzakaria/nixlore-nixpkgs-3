From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frozen-bubble: install desktop file
Date: Tue, 05 May 2020 09:19:53 +0000
Message-ID: <86914.patch.e2dcfec02b6d@nixpkgs.nixlore.dev>
In-Reply-To: <86914@nixpkgs.nixlore.dev>
References: <86914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86914/commits/e2dcfec02b6d63fcf9d30063a419f9ce669ed508
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frozen-bubble/default.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/frozen-bubble/default.nix b/pkgs/games/frozen-bubble/default.nix
index 6883acb6014c..e27a4101e23e 100644
--- a/pkgs/games/frozen-bubble/default.nix
+++ b/pkgs/games/frozen-bubble/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, perlPackages, pkg-config, SDL, SDL_mixer, SDL_Pango, glib }:
+{ lib, makeDesktopItem, copyDesktopItems, fetchurl, perlPackages, pkgconfig, SDL, SDL_mixer, SDL_Pango, glib }:
 
 perlPackages.buildPerlModule {
   pname = "frozen-bubble";
@@ -10,16 +10,31 @@ perlPackages.buildPerlModule {
   };
   patches = [ ./fix-compilation.patch ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkgconfig copyDesktopItems ];
 
   buildInputs =  [ glib SDL SDL_mixer SDL_Pango perlPackages.SDL perlPackages.FileSlurp ];
   propagatedBuildInputs = with perlPackages; [ AlienSDL CompressBzip2 FileShareDir FileWhich IPCSystemSimple LocaleMaketextLexicon ];
 
   perlPreHook = "export LD=$CC";
 
-  meta = {
+  desktopItems = [ (makeDesktopItem {
+    name = "frozen-bubble";
+    exec = "frozen-bubble";
+    icon = "frozen-bubble";
+    desktopName = "Frozen Bubble";
+    comment     = "Pop out the bubbles!";
+    categories  = "Game;ArcadeGame;";
+  }) ];
+
+  postInstall = ''
+    for size in 16x16 32x32 48x48 64x64; do
+      install -Dm644 share/icons/frozen-bubble-icon-$size.png $out/share/icons/hicolor/$size/apps/frozen-bubble.png
+    done
+  '';
+
+  meta = with lib; {
     description = "Puzzle with Bubbles";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ puckipedia ];
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ puckipedia ];
   };
 }
