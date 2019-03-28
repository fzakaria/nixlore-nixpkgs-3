From: "Edward Amsden" <edward.amsden@plowtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/digital-ocean-image: fix string quoting in digital-ocean-init.nix
Date: Thu, 28 Mar 2019 00:53:31 +0000
Message-ID: <58464.patch.46ea943162c8@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464/commits/46ea943162c880106b1535bb50a6d4e363994500
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/digital-ocean-init.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
index c339a2ca68bd..0cb2d58cf53d 100644
--- a/nixos/modules/virtualisation/digital-ocean-init.nix
+++ b/nixos/modules/virtualisation/digital-ocean-init.nix
@@ -13,7 +13,7 @@ with lib;
       description = "Reconfigure the system from Digital Ocean uesrdata on startup";
       wantedBy = [ "multi-user.target" ];
       unitConfig = {
-        ConditionFileExists=!/etc/nixos/configuration.nix;
+        ConditionFileExists = "!/etc/nixos/configuration.nix";
         After = [ "network-online.target" ];
         Wants = [ "network-online.target" ];
       };
