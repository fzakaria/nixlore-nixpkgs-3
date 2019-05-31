From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wireguard: attempt infinity times to resolve a peer
Date: Fri, 31 May 2019 18:50:10 +0000
Message-ID: <62325.patch.1de35c7f5ecb@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325/commits/1de35c7f5ecbfe3c5bae252f660068669eb62b7a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index d98446642de6..c07481582c2f 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -246,6 +246,7 @@ let
         after = [ "wireguard-${interfaceName}.service" ];
         wantedBy = [ "multi-user.target" ];
         environment.DEVICE = interfaceName;
+        environment.WG_ENDPOINT_RESOLUTION_RETRIES = "infinity";
         path = with pkgs; [ iproute wireguard-tools ];
 
         serviceConfig = {
