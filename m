From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos: fix syntax error in alsa module
Date: Thu, 22 Feb 2018 19:18:18 +0000
Message-ID: <35355.patch.58b07ac10aba@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355/commits/58b07ac10abae668dafd579fabbd29f0affbe2cd
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index c02a8ed4dda2..6088aa45372e 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -78,7 +78,7 @@ in
   ###### implementation
 
   config = {
-      sound.enable = mkDefault !(versionAtLeast config.system.stateVersion "18.03")
+      sound.enable = mkDefault !(versionAtLeast config.system.stateVersion "18.03");
     } // mkIf config.sound.enable {
 
     environment.systemPackages = [ alsaUtils ];
