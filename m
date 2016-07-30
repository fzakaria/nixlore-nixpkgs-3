From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/x11: remove unneccessary special cases
Date: Sat, 30 Jul 2016 11:53:22 +0000
Message-ID: <17378.patch.07fc65289a92@nixpkgs.nixlore.dev>
In-Reply-To: <17378@nixpkgs.nixlore.dev>
References: <17378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17378/commits/07fc65289a9210e0e5de32dbf0e93b558c45d759
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 02fa5851d10e..e7df2e6b4690 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -14,9 +14,6 @@ let
   # Map video driver names to driver packages. FIXME: move into card-specific modules.
   knownVideoDrivers = {
     virtualbox = { modules = [ kernelPackages.virtualboxGuestAdditions ]; driverName = "vboxvideo"; };
-    ati = { modules = with pkgs.xorg; [ xf86videoati ]; };
-    intel = { modules = with pkgs.xorg; [ xf86videointel ]; };
-    modesetting = { modules = []; };
   };
 
   fontsForXServer =
