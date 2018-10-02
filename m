From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: Add an option whether to use a local DNS resolver
Date: Tue, 02 Oct 2018 16:44:24 +0000
Message-ID: <47669.patch.ba5d2aec28be@nixpkgs.nixlore.dev>
In-Reply-To: <47669@nixpkgs.nixlore.dev>
References: <47669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47669/commits/ba5d2aec28be808dce4d55e021f96e578c70d8ce
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autodetection is normally fine but e.g. if one runs BIND as an
authoritative DNS server without caching or forwarding this can be
problematic (the host won't be able to resolve any DNS requests). By
introducing an option for this behaviour it is easily possible to
explicitly enable or disable the use of a local resolver, which will
override the autodetection.
---
 nixos/modules/config/networking.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 1ef5313d3fdd..07128b7ea916 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -9,10 +9,6 @@ let
   cfg = config.networking;
   dnsmasqResolve = config.services.dnsmasq.enable &&
                    config.services.dnsmasq.resolveLocalQueries;
-  hasLocalResolver = config.services.bind.enable ||
-                     config.services.unbound.enable ||
-                     dnsmasqResolve;
-
   resolvconfOptions = cfg.resolvconfOptions
     ++ optional cfg.dnsSingleRequest "single-request"
     ++ optional cfg.dnsExtensionMechanism "edns0";
@@ -91,6 +87,24 @@ in
       '';
     };
 
+    networking.useLocalResolver = lib.mkOption {
+      type = types.bool;
+      default = config.services.bind.enable ||
+                config.services.unbound.enable ||
+                dnsmasqResolve;
+      defaultText = ''
+        config.services.bind.enable ||
+        config.services.unbound.enable ||
+        dnsmasqResolve
+      '';
+      example = false;
+      description = ''
+        Whether to use a local DNS resolver (must be running and properly
+        configured) to answer DNS requests. The default is to enable this
+        option if a known DNS server is enabled (autodetection).
+      '';
+    };
+
     networking.resolvconfOptions = lib.mkOption {
       type = types.listOf types.str;
       default = [];
@@ -236,7 +250,7 @@ in
             '' + optionalString (length resolvconfOptions > 0) ''
               # Options as described in resolv.conf(5)
               resolv_conf_options='${concatStringsSep " " resolvconfOptions}'
-            '' + optionalString hasLocalResolver ''
+            '' + optionalString cfg.useLocalResolver ''
               # This hosts runs a full-blown DNS resolver.
               name_servers='127.0.0.1'
             '' + optionalString dnsmasqResolve ''
