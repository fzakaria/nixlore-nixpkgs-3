From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/pantheon: use Pantheon's greeter
Date: Sat, 14 Sep 2019 01:40:05 +0000
Message-ID: <68729.patch.5e936cab202f@nixpkgs.nixlore.dev>
In-Reply-To: <68729@nixpkgs.nixlore.dev>
References: <68729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68729/commits/5e936cab202fc356bf727d1d6f188bcf876a4c07
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now consider this usable in NixOS without reflecting
negatively on NixOS as a whole. For example this greeter
is immune to issues like #60651.
---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 38440ccbd032..d80ea9a53e80 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -79,8 +79,7 @@ in
         Using Pantheon without LightDM as a displayManager will break screenlocking from the UI.
       '';
 
-    services.xserver.displayManager.lightdm.enable = mkDefault true;
-    services.xserver.displayManager.lightdm.greeters.gtk.enable = mkDefault true;
+    services.xserver.displayManager.lightdm.greeters.pantheon.enable = mkDefault true;
 
     # If not set manually Pantheon session cannot be started
     # Known issue of https://github.com/NixOS/nixpkgs/pull/43992
