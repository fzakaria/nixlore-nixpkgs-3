From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fixup! fixup! installer: Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 04:25:08 +0000
Message-ID: <66313.patch.70e686997e83@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313/commits/70e686997e8355890d1e743780245bf9046085b9
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Don't use old users.extraUsers option.
* Don't set uid.
---
 nixos/modules/profiles/installation-device.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index e2ca60b735a9..55d800175c7b 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -35,9 +35,8 @@ with lib;
     services.udisks2.enable = mkDefault false;
 
     # Use less privileged live user
-    users.extraUsers.live = {
+    users.users.live = {
       isNormalUser = true;
-      uid = 1000;
       extraGroups = [ "wheel" "networkmanager" "video" ];
       # Allow the graphical user to login without password
       initialHashedPassword = "";
