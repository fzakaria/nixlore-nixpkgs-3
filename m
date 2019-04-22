From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/virtualbox: Fixes configuration to evaluate"
Date: Mon, 22 Apr 2019 00:07:49 +0000
Message-ID: <59994.patch.dcf216c4041b@nixpkgs.nixlore.dev>
In-Reply-To: <59994@nixpkgs.nixlore.dev>
References: <59994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59994/commits/dcf216c4041b1c873e92d583cfd4405cf3ab751a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index ab65523592d7..840ac2e291d6 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -100,10 +100,10 @@ in {
     boot.growPartition = true;
     boot.loader.grub.device = "/dev/sda";
 
-    swapDevices = [{
+    swap.swapDevices = {
       device = "/var/swap";
       size = 2048;
-    }];
+    };
 
     virtualisation.virtualbox.guest.enable = true;
 
