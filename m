From: "Robert Klotzner" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] coturn service: Fix coturn to properly come up (#29415)
Date: Fri, 22 Sep 2017 15:06:04 +0000
Message-ID: <29669.patch.00b7744d46a1@nixpkgs.nixlore.dev>
In-Reply-To: <29669@nixpkgs.nixlore.dev>
References: <29669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29669/commits/00b7744d46a1fd1a9577db9197358b7512c1d36b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

properly also in case dhcpcd being used.

Without network-online.target, coturn will fail to listen on addresses that
come up with dhcpcd.

(cherry picked from commit a9f60224f8c31675d941a3793de9df824aee5cc4)
---
 nixos/modules/services/networking/coturn.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
index 65273a4bf939..b3c64490d97e 100644
--- a/nixos/modules/services/networking/coturn.nix
+++ b/nixos/modules/services/networking/coturn.nix
@@ -307,7 +307,8 @@ in {
 
     systemd.services.coturn = {
       description = "coturn TURN server";
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
       unitConfig = {
