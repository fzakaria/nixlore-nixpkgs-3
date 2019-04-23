From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard: set `networking.firewall.allowedUDPPorts` automatically
Date: Tue, 23 Apr 2019 21:37:42 +0000
Message-ID: <60124.patch.50d62e2c0a70@nixpkgs.nixlore.dev>
In-Reply-To: <60124@nixpkgs.nixlore.dev>
References: <60124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60124/commits/50d62e2c0a703c7b7233fd7a20e1134750b6ded8
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the wireguard module to automatically add the provided
`listenPort` for an interface to the list of allowed udp ports in the
firewall. This means that users don't have to do this themselves when
configuring a wireguard server.
---
 nixos/modules/services/networking/wireguard.nix | 1 +
 nixos/tests/wireguard/default.nix               | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 41aff1480a05..e89f86a2d4ec 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -284,6 +284,7 @@ in
 
     systemd.services = mapAttrs' generateUnit cfg.interfaces;
 
+    networking.firewall.allowedUDPPorts = filter (i: i != null) (mapAttrsToList (name: values: values.listenPort) cfg.interfaces);
   };
 
 }
diff --git a/nixos/tests/wireguard/default.nix b/nixos/tests/wireguard/default.nix
index b0797b963235..d4a88da3b620 100644
--- a/nixos/tests/wireguard/default.nix
+++ b/nixos/tests/wireguard/default.nix
@@ -28,7 +28,6 @@ import ../make-test.nix ({ pkgs, ...} : {
         };
       };
 
-      networking.firewall.allowedUDPPorts = [ 23542 ];
       networking.wireguard.interfaces.wg0 = {
         ips = [ "10.23.42.1/32" "fc00::1/128" ];
         listenPort = 23542;
