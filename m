From: "Edward Amsden" <edward.amsden@plowtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] digital-ocean-image: Check that /etc/nixos/configuration.nix does not exists before writing it from user data
Date: Thu, 28 Mar 2019 00:53:29 +0000
Message-ID: <58464.patch.0b98a3fe82e3@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464/commits/0b98a3fe82e34e75d94d837cac8314f46a61db69
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/digital-ocean-init.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
index 4a769e42480f..c339a2ca68bd 100644
--- a/nixos/modules/virtualisation/digital-ocean-init.nix
+++ b/nixos/modules/virtualisation/digital-ocean-init.nix
@@ -13,6 +13,7 @@ with lib;
       description = "Reconfigure the system from Digital Ocean uesrdata on startup";
       wantedBy = [ "multi-user.target" ];
       unitConfig = {
+        ConditionFileExists=!/etc/nixos/configuration.nix;
         After = [ "network-online.target" ];
         Wants = [ "network-online.target" ];
       };
