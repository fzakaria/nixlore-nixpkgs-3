From: "Svein Ove Aas" <svein@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia: Improve assertion documentation
Date: Wed, 12 Dec 2018 15:26:23 +0000
Message-ID: <51913.patch.4e5b3656440b@nixpkgs.nixlore.dev>
In-Reply-To: <51913@nixpkgs.nixlore.dev>
References: <51913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51913/commits/4e5b3656440b298f10022c1330f24b1d9f3ccbd1
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 8f1e2671ece0..b680c3c1ccb5 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -102,7 +102,7 @@ in
     assertions = [
       {
         assertion = with config.services.xserver.displayManager; gdm.enable -> !gdm.wayland;
-        message = "NVIDIA drivers don't support wayland";
+        message = "NVIDIA drivers don't support wayland, set services.xserver.displayManager.gdm.wayland=false";
       }
       {
         assertion = !optimusCfg.enable ||
