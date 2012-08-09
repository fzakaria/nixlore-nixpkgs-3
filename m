From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft: update to 1.3.1
Date: Thu, 09 Aug 2012 21:42:08 +0000
Message-ID: <95.patch.389a76c0856d@nixpkgs.nixlore.dev>
In-Reply-To: <95@nixpkgs.nixlore.dev>
References: <95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95/commits/389a76c0856d20da6ac062bb9cb90dd2e263c367
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index 171e73896c65..3281f07335b0 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -2,11 +2,11 @@
 , mesa, openal}:
 
 stdenv.mkDerivation {
-  name = "minecraft-1.2.5";
+  name = "minecraft-1.3.1";
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/MinecraftDownload/launcher/minecraft.jar";
-    sha256 = "0yp3wgy93wm746dkv6kbljhmzdqbcg4qhwkvnaaq4ml84mvvjp38";
+    sha256 = "0j8a889w174vwgcxl4yqgp2kbqqha3x505fn7izz38srlx59gnwj";
   };
 
   phases = "installPhase";
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   meta = {
       description = "A sandbox-building game";
       homepage = http://www.minecraft.net;
-      maintainers = [ "Carles Pagès <page@cubata.homelinux.net>" stdenv.lib.maintainers.shlevy ];
+      maintainers = [ stdenv.lib.maintainers.page stdenv.lib.maintainers.shlevy ];
       license = "unfree-redistributable";
   };
 }
