From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update containers.nix
Date: Mon, 14 Dec 2015 13:25:29 +0000
Message-ID: <11705.patch.bc01b3409ec9@nixpkgs.nixlore.dev>
In-Reply-To: <11705@nixpkgs.nixlore.dev>
References: <11705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11705/commits/bc01b3409ec9d3d88c99478490201c208e502814
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we create a new container, we want to record the brief name in /etc/hosts for use.  But this records the container's local address in host's /etc/hosts, this IP we can‘t access from host side, so instead of the container's host address.
---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 121ecbc9bf2c..1d234da2d086 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -414,7 +414,7 @@ in
     # Generate /etc/hosts entries for the containers.
     networking.extraHosts = concatStrings (mapAttrsToList (name: cfg: optionalString (cfg.localAddress != null)
       ''
-        ${cfg.localAddress} ${name}.containers
+        ${cfg.hostAddress} ${name}.containers
       '') config.containers);
 
     networking.dhcpcd.denyInterfaces = [ "ve-*" ];
