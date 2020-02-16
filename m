From: "tobim" <tobim+github@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make tmpfiles statements more consistent
Date: Sun, 16 Feb 2020 14:49:28 +0000
Message-ID: <80274.patch.eeb0e46e4e2f@nixpkgs.nixlore.dev>
In-Reply-To: <80274@nixpkgs.nixlore.dev>
References: <80274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80274/commits/eeb0e46e4e2f3ae9aba5807f079bd3eb7dd65f1d
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... by removing an unneeded explicit `-` for the directory age field where this parameter is already the default.

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 nixos/modules/services/x11/display-managers/gdm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 9bf1e664cb32..e0ac47bb766d 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -166,7 +166,7 @@ in
       };
 
     systemd.tmpfiles.rules = [
-      "d /run/gdm/.config 0711 gdm gdm -"
+      "d /run/gdm/.config 0711 gdm gdm"
     ] ++ optionals config.hardware.pulseaudio.enable [
       "d /run/gdm/.config/pulse 0711 gdm gdm"
       "L+ /run/gdm/.config/pulse/${pulseConfig.name} - - - - ${pulseConfig}"
