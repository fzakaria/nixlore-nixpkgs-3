From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] strongswan-swanctl: disable the structured strongswan config for now in favour of a literal config
Date: Sat, 05 Aug 2017 13:07:23 +0000
Message-ID: <27958.patch.018f66020fe1@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958/commits/018f66020fe1b5d13643521a5087bae8a4c26010
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the number of option by over 600.
---
 .../networking/strongswan-swanctl/module.nix   | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/module.nix b/nixos/modules/services/networking/strongswan-swanctl/module.nix
index 8bfb62e6b031..30d039a2b7a9 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/module.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/module.nix
@@ -9,7 +9,7 @@ let
   # TODO: auto-generate these files using:
   # https://github.com/strongswan/strongswan/tree/master/conf
   # IDEA: extend the format-options.py script to output these Nix files.
-  strongswanParams = import ./strongswan-params.nix lib;
+  #strongswanParams = import ./strongswan-params.nix lib;
   swanctlParams    = import ./swanctl-params.nix    lib;
 in  {
   options.services.strongswan-swanctl = {
@@ -24,7 +24,18 @@ in  {
       '';
     };
 
-    strongswan = paramsToOptions strongswanParams;
+    strongswan.extraConfig = mkOption {
+      type = types.str;
+      default = "";
+      description = ''
+        Contents of the <literal>strongswan.conf</literal> file.
+      '';
+    };
+
+    # The structured strongswan configuration is commented out for
+    # now in favour of the literal config above. We should first
+    # discus if we want to add the 600+ options by default.
+    #strongswan = paramsToOptions strongswanParams;
     swanctl    = paramsToOptions swanctlParams;
   };
 
@@ -65,7 +76,8 @@ in  {
       path = with pkgs; [ kmod iproute iptables utillinux ];
       environment.STRONGSWAN_CONF = pkgs.writeTextFile {
         name = "strongswan.conf";
-        text = paramsToConf cfg.strongswan strongswanParams;
+        #text = paramsToConf cfg.strongswan strongswanParams;
+        text = cfg.strongswan.extraConfig;
       };
       restartTriggers = [ config.environment.etc."swanctl/swanctl.conf".source ];
       serviceConfig = {
