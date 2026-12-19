From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] dethrace: install desktop entry
Date: Sat, 19 Dec 2026 14:19:35 +0000
Message-ID: <604678.patch.6e64c71d7586@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/6e64c71d75864a2260311b670c2251c89be2eb2a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/de/dethrace/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/de/dethrace/package.nix b/pkgs/by-name/de/dethrace/package.nix
index 6d479d2fdca9..04a012894ab5 100644
--- a/pkgs/by-name/de/dethrace/package.nix
+++ b/pkgs/by-name/de/dethrace/package.nix
@@ -26,7 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 dethrace $out/bin/dethrace
+
+    install -Dm644 ../packaging/dethrace.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/dethrace.desktop \
+      --replace-fail "Icon=icon_source" "Icon=dethrace" \
+      --replace-fail "Game;Action;Simulator" "Game;ActionGame;Simulation;"
+    install -Dm644 ../packaging/icon_source.png $out/share/pixmaps/dethrace.png
+
+    runHook postInstall
   '';
 
   meta = {
