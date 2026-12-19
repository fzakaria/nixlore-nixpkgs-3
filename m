From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] mars: install desktop entry
Date: Sat, 19 Dec 2026 14:19:46 +0000
Message-ID: <604678.patch.40504cfbde55@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/40504cfbde5556e5e05736e0f5b6115e2f7fd484
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ma/mars/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
index ee1d0ae00095..4baaa8f9d445 100644
--- a/pkgs/by-name/ma/mars/package.nix
+++ b/pkgs/by-name/ma/mars/package.nix
@@ -48,6 +48,13 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  postInstall = ''
+    install -Dm644 resources/marsshooter.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/marsshooter.desktop \
+      --replace-fail "Exec=marsshooter" "Exec=mars"
+    install -Dm644 resources/marsshooter.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   meta = {
     homepage = "https://mars-game.sourceforge.net/";
     description = "Game about fighting with ships in a 2D space setting";
