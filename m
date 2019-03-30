From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rename: drop system.nixos.{stateVersion, defaultChannel}
Date: Sat, 30 Mar 2019 22:21:42 +0000
Message-ID: <58596.patch.ffd2e9b57254@nixpkgs.nixlore.dev>
In-Reply-To: <58596@nixpkgs.nixlore.dev>
References: <58596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58596/commits/ffd2e9b57254a0558557ae95d5f64959df513967
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comment said to remove these before 18.09 was released :(
---
 nixos/modules/rename.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index eb2cc51e502b..325f92308402 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -4,11 +4,6 @@ with lib;
 
 {
   imports = [
-    # !!! These were renamed the other way, but got reverted later.
-    # !!! Drop these before 18.09 is released.
-    (mkRenamedOptionModule [ "system" "nixos" "stateVersion" ] [ "system" "stateVersion" ])
-    (mkRenamedOptionModule [ "system" "nixos" "defaultChannel" ] [ "system" "defaultChannel" ])
-
     (mkRenamedOptionModule [ "networking" "enableRT73Firmware" ] [ "hardware" "enableRedistributableFirmware" ])
     (mkRenamedOptionModule [ "networking" "enableIntel3945ABGFirmware" ] [ "hardware" "enableRedistributableFirmware" ])
     (mkRenamedOptionModule [ "networking" "enableIntel2100BGFirmware" ] [ "hardware" "enableRedistributableFirmware" ])
