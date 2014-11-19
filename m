From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] nixos/systemd: ip-up and network-online targets should come after networkd-wait-online
Date: Wed, 19 Nov 2014 03:08:34 +0000
Message-ID: <5043.patch.0626c1ecf054@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043/commits/0626c1ecf054d61c4fd75dfb85997b814dca6259
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index f34c16b9ac04..290b25383321 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1027,7 +1027,10 @@ in
       restartTriggers = [ config.environment.etc."systemd/network".source ];
     };
 
-    systemd.services.systemd-networkd-wait-online.wantedBy = [ "network-online.target" ];
+    systemd.services.systemd-networkd-wait-online = {
+      before = [ "network-online.target" "ip-up.target" ];
+      wantedBy = [ "network-online.target" "ip-up.target" ];
+    };
 
     systemd.services."systemd-network-wait-online@" = {
       description = "Wait for Network Interface %I to be Configured";
