From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] networkmanager service: Restart the service after a config change
Date: Fri, 03 Mar 2017 21:59:02 +0000
Message-ID: <23464.patch.aaee4be8ff10@nixpkgs.nixlore.dev>
In-Reply-To: <23464@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464/commits/aaee4be8ff100c382d023f016c26b29f010498a9
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 61b41db72279..23a04b8db794 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -261,6 +261,7 @@ in {
 
     systemd.services."network-manager" = {
       wantedBy = [ "network.target" ];
+      restartTriggers = [ configFile ];
 
       preStart = ''
         mkdir -m 700 -p /etc/NetworkManager/system-connections
