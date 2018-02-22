From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos: fix another syntax error (local instantiation succeeds now)
Date: Thu, 22 Feb 2018 19:18:19 +0000
Message-ID: <35355.patch.3af0ff2b549a@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355/commits/3af0ff2b549a0a98f8a1bd0331fd690aa0874839
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 6088aa45372e..64c1d7b19c96 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -78,7 +78,7 @@ in
   ###### implementation
 
   config = {
-      sound.enable = mkDefault !(versionAtLeast config.system.stateVersion "18.03");
+      sound.enable = mkDefault (!versionAtLeast config.system.stateVersion "18.03");
     } // mkIf config.sound.enable {
 
     environment.systemPackages = [ alsaUtils ];
