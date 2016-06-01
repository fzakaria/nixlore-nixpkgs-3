From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert addition of resolved.dns
Date: Wed, 01 Jun 2016 14:19:38 +0000
Message-ID: <15897.patch.30c07d859597@nixpkgs.nixlore.dev>
In-Reply-To: <15897@nixpkgs.nixlore.dev>
References: <15897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15897/commits/30c07d8595975302c4028533d201960690625745
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in favor of networking.nameservers
---
 nixos/modules/system/boot/resolved.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index a23b25fcf822..4b7c545dcc0d 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -16,15 +16,6 @@ in
       '';
     };
 
-    services.resolved.dns = mkOption {
-      default = config.networking.nameservers;
-      example = [ "8.8.8.8" "2001:4860:4860::8844" ];
-      type = types.listOf types.str;
-      description = ''
-        A list of IPv4 and IPv6 addresses to use as system DNS servers.
-      '';
-    };
-
     services.resolved.fallbackDns = mkOption {
       default = [ ];
       example = [ "8.8.8.8" "2001:4860:4860::8844" ];
@@ -89,7 +80,8 @@ in
 
     environment.etc."systemd/resolved.conf".text = ''
       [Resolve]
-      ${optionalString (cfg.dns != []) "DNS=${concatStringsSep " " cfg.dns}"}
+      ${optionalString (config.networking.nameservers != [])
+        "DNS=${concatStringsSep " " config.networking.nameservers}"}
       ${optionalString (cfg.fallbackDns != [])
         "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
       ${optionalString (cfg.domains != [])
