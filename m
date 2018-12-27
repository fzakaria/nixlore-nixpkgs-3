From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] frogatto: rm unused engine_path
Date: Thu, 27 Dec 2018 20:45:25 +0000
Message-ID: <52989.patch.e08e8ef46332@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/e08e8ef46332763ab584a7fd9008a2b9a76796ad
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
index 31e0446d0804..f86ca42b0047 100644
--- a/pkgs/games/frogatto/default.nix
+++ b/pkgs/games/frogatto/default.nix
@@ -23,9 +23,7 @@ in buildEnv rec {
   paths = [ engine data desktopItem ];
   pathsToLink = [ "/bin" "/share/frogatto/data" "/share/frogatto/images" "/share/frogatto/modules" ];
 
-  postBuild = with stdenv.lib; let
-    engine_path = lib.getOutput "bin" engine;
-  in ''
+  postBuild = ''
     wrapProgram $out/bin/frogatto \
       --run "cd $out/share/frogatto"
 
