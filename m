From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update containers.nix
Date: Mon, 14 Dec 2015 13:25:30 +0000
Message-ID: <11705.patch.096d66f902c4@nixpkgs.nixlore.dev>
In-Reply-To: <11705@nixpkgs.nixlore.dev>
References: <11705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11705/commits/096d66f902c40350b1e43641e2f437c251a31473
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 1d234da2d086..0299de51c872 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -412,7 +412,7 @@ in
       }) config.containers;
 
     # Generate /etc/hosts entries for the containers.
-    networking.extraHosts = concatStrings (mapAttrsToList (name: cfg: optionalString (cfg.localAddress != null)
+    networking.extraHosts = concatStrings (mapAttrsToList (name: cfg: optionalString (cfg.hostAddress != null)
       ''
         ${cfg.hostAddress} ${name}.containers
       '') config.containers);
