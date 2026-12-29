From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netbird: don't touch networkd config when no clients are configured
Date: Tue, 29 Dec 2026 15:49:56 +0000
Message-ID: <608982.patch.67f166a46063@nixpkgs.nixlore.dev>
In-Reply-To: <608982@nixpkgs.nixlore.dev>
References: <608982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608982/commits/67f166a460638efa5d373f7d3e73ae874ff59b27
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index d5274c42abbd..41175e4f319d 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -570,7 +570,7 @@ in
       );
 
       # Prevent networkd from clearing NetBird's routes and routing policy rules, as `netbird service install` does.
-      systemd.network.config.networkConfig = {
+      systemd.network.config.networkConfig = mkIf (cfg.clients != { }) {
         ManageForeignRoutes = mkDefault false;
         ManageForeignRoutingPolicyRules = mkDefault false;
       };
