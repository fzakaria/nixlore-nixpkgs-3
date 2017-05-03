From: "jammerful" <jammerful@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shibboleth-sp module: Set Config File Path for FastCGI Units
Date: Wed, 03 May 2017 00:00:20 +0000
Message-ID: <25467.patch.d8c1977bb55a@nixpkgs.nixlore.dev>
In-Reply-To: <25467@nixpkgs.nixlore.dev>
References: <25467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25467/commits/d8c1977bb55a8db63e25b2ede84e25796f88d6b1
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this environment variable both shibauthorizer and
shibresponder default to ${pkgs.shibboleth-sp}etc/shibboleth/shibboleth2.xml
---
 nixos/modules/services/security/shibboleth-sp.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/shibboleth-sp.nix b/nixos/modules/services/security/shibboleth-sp.nix
index 9659188349eb..07acf27f0f63 100644
--- a/nixos/modules/services/security/shibboleth-sp.nix
+++ b/nixos/modules/services/security/shibboleth-sp.nix
@@ -53,6 +53,7 @@ in {
       after       = [ "network.target" ];
       wantedBy    = [ "multi-user.target" ];
       path    	  = [ "${pkgs.spawn_fcgi}" ];
+      environment.SHIBSP_CONFIG = "${cfg.configFile}";
       serviceConfig = {
         ExecStart = "${pkgs.spawn_fcgi}/bin/spawn-fcgi -n -p ${toString cfg.fastcgi.shibResponderPort} ${pkgs.shibboleth-sp}/lib/shibboleth/shibresponder";
       };
@@ -63,6 +64,7 @@ in {
       after       = [ "network.target" ];
       wantedBy    = [ "multi-user.target" ];
       path    	  = [ "${pkgs.spawn_fcgi}" ];
+      environment.SHIBSP_CONFIG = "${cfg.configFile}";
       serviceConfig = {
         ExecStart = "${pkgs.spawn_fcgi}/bin/spawn-fcgi -n -p ${toString cfg.fastcgi.shibAuthorizerPort} ${pkgs.shibboleth-sp}/lib/shibboleth/shibauthorizer";
       };
