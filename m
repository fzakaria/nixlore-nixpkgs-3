From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] frogatto: just link desktopItem
Date: Thu, 27 Dec 2018 20:45:23 +0000
Message-ID: <52989.patch.2d8c846c8c14@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/2d8c846c8c1458cfdc9b94de35d5f97653d6f099
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
index 051fe9b39592..31e0446d0804 100644
--- a/pkgs/games/frogatto/default.nix
+++ b/pkgs/games/frogatto/default.nix
@@ -28,7 +28,9 @@ in buildEnv rec {
   in ''
     wrapProgram $out/bin/frogatto \
       --run "cd $out/share/frogatto"
-    cp -r ${desktopItem}/share/applications $out/share/
+
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
   '';
 
   meta = with stdenv.lib; {
