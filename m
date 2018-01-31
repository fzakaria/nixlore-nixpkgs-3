From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dante service: change to network-online.target dep
Date: Wed, 31 Jan 2018 01:40:14 +0000
Message-ID: <34435.patch.4675fed6ad77@nixpkgs.nixlore.dev>
In-Reply-To: <34435@nixpkgs.nixlore.dev>
References: <34435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34435/commits/4675fed6ad77dd39a545f795b2b77c25b9552cea
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network-online.target properly depends on the underlying network
management tool (e.g. NixOS static configuration scripts, dhcpcd,
NetworkManager, networkd) signalling that all interfaces are up and
appropriately configured (to whatever degree possible/required), whereas
network.target only indicates that the network management tool itself
has started.
---
 nixos/modules/services/networking/dante.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dante.nix b/nixos/modules/services/networking/dante.nix
index a9a77f3412af..32acce51e692 100644
--- a/nixos/modules/services/networking/dante.nix
+++ b/nixos/modules/services/networking/dante.nix
@@ -47,7 +47,7 @@ in
 
     systemd.services.dante = {
       description   = "Dante SOCKS v4 and v5 compatible proxy server";
-      after         = [ "network.target" ];
+      after         = [ "network-online.target" ];
       wantedBy      = [ "multi-user.target" ];
 
       serviceConfig = {
