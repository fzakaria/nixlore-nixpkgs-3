From: "Edward Amsden" <edward.amsden@plowtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/digital-ocean-image: fix misleading comment on hostname default
Date: Thu, 28 Mar 2019 00:53:32 +0000
Message-ID: <58464.patch.5b63fcf764b9@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464/commits/5b63fcf764b94994e74013d140681037ff38f62f
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/digital-ocean-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
index 90c775664680..4392e7cd7220 100644
--- a/nixos/modules/virtualisation/digital-ocean-config.nix
+++ b/nixos/modules/virtualisation/digital-ocean-config.nix
@@ -53,7 +53,7 @@ with lib;
       };
       networking = {
         firewall.allowedTCPPorts = [ 22 ];
-        hostName = mkDefault ""; # use dhcp
+        hostName = mkDefault ""; # use Digital Ocean metadata server
         useNetworkd = true;
       };
 
