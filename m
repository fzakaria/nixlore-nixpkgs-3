From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] wireguard: fix listenPort
Date: Sun, 16 Jul 2017 20:23:30 +0000
Message-ID: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
In-Reply-To: <27433@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433/commits/a93e3a98dbc1893d0b37a6e13c5716f4603a8be9
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index ffd205861d3a..d5b21ef1a23b 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -192,7 +192,7 @@ let
             ) values.ips)
 
             ("${wgCommand} set ${name} private-key ${privKey}" +
-            optionalString (values.listenPort != null) " listen-port ${values.listenPort}")
+            optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}")
 
             (map (peer:
             assert (peer.presharedKeyFile == null) || (peer.presharedKey == null); # at most one of the two must be set
