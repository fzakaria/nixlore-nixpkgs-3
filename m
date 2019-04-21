From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualbox: Fixes configuration to evaluate
Date: Sun, 21 Apr 2019 03:05:36 +0000
Message-ID: <59945.patch.429e55471445@nixpkgs.nixlore.dev>
In-Reply-To: <59945@nixpkgs.nixlore.dev>
References: <59945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59945/commits/429e5547144528699099b2905983cceecebdc7ff
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue introduced by #57557
---
 nixos/modules/virtualisation/virtualbox-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 840ac2e291d6..ab65523592d7 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -100,10 +100,10 @@ in {
     boot.growPartition = true;
     boot.loader.grub.device = "/dev/sda";
 
-    swap.swapDevices = {
+    swapDevices = [{
       device = "/var/swap";
       size = 2048;
-    };
+    }];
 
     virtualisation.virtualbox.guest.enable = true;
 
