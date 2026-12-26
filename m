From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/81] allegro5: fix useSDL option
Date: Sat, 26 Dec 2026 17:02:47 +0000
Message-ID: <607698.patch.14f2bcad23d4@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/14f2bcad23d42c3f2b2e39f81e470d2c17a39332
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/al/allegro5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/allegro5/package.nix b/pkgs/by-name/al/allegro5/package.nix
index 7bbbc6328bde..0a34744f038e 100644
--- a/pkgs/by-name/al/allegro5/package.nix
+++ b/pkgs/by-name/al/allegro5/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
     "-DCMAKE_SKIP_RPATH=ON"
   ]
   ++ lib.optionals useSDL [
-    "ALLEGRO_SDL=ON"
+    "-DALLEGRO_SDL=ON"
   ];
 
   outputs = [
