From: "Vlad Ki" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualboxGuest: replace requires/after with bindsTo
Date: Mon, 01 Jun 2015 11:49:07 +0000
Message-ID: <8113.patch.07fcee0ad885@nixpkgs.nixlore.dev>
In-Reply-To: <8113@nixpkgs.nixlore.dev>
References: <8113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8113/commits/07fcee0ad8852964e1f6bc97d860794a1d1b0c88
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise multi-user.target is not met until 90 seconds of waiting for the device have passed. Looks like `ConditionVirtualization` is considered too late down the dep graph.
---
 nixos/modules/virtualisation/virtualbox-guest.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index a0e4bd558e05..9a93b13e0298 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -49,8 +49,7 @@ in
       { description = "VirtualBox Guest Services";
 
         wantedBy = [ "multi-user.target" ];
-        requires = [ "dev-vboxguest.device" ];
-        after = [ "dev-vboxguest.device" ];
+        bindsTo = [ "dev-vboxguest.device" ];
 
         unitConfig.ConditionVirtualization = "oracle";
 
