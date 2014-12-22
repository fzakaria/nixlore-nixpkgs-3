From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Strongswan: updown script uses ip and iptables utilities
Date: Mon, 22 Dec 2014 20:31:23 +0000
Message-ID: <5440.patch.2b91b9b5941d@nixpkgs.nixlore.dev>
In-Reply-To: <5440@nixpkgs.nixlore.dev>
References: <5440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5440/commits/2b91b9b5941d9ef31ab4e0772ffa03c023abd2cc
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index 19ad635d07e7..8778b0364f9a 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -118,7 +118,7 @@ in
     systemd.services.strongswan = {
       description = "strongSwan IPSec Service";
       wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [ kmod ]; # XXX Linux
+      path = with pkgs; [ kmod iproute iptables utillinux ]; # XXX Linux
       wants = [ "keys.target" ];
       after = [ "network.target" "keys.target" ];
       environment = {
