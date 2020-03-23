From: "Kolby Crouch" <kjc.devel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: fix picodrive on aarch64
Date: Mon, 23 Mar 2020 19:24:20 +0000
Message-ID: <83240.patch.1dc1789806d4@nixpkgs.nixlore.dev>
In-Reply-To: <83240@nixpkgs.nixlore.dev>
References: <83240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83240/commits/1dc1789806d4cc7544d707fb8c8d2d2a085f8f6b
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index e055e5a15fae..b1d01e12b626 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -786,7 +786,7 @@ in with stdenv.lib.licenses;
     SDL_CONFIG = "${SDL.dev}/bin/sdl-config";
     dontAddPrefix = true;
     configurePlatforms = [];
-    meta.badPlatforms = [ "aarch64-linux" ];
+    makeFlags = stdenv.lib.optional stdenv.hostPlatform.isAarch64 [ "platform=aarch64" ];
   };
 
   play = mkLibRetroCore {
