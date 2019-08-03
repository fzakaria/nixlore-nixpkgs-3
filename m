From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openvpn: user, forwarding and local state dir
Date: Sat, 03 Aug 2019 22:31:40 +0000
Message-ID: <65878.patch.ab9a1142a46b@nixpkgs.nixlore.dev>
In-Reply-To: <65878@nixpkgs.nixlore.dev>
References: <65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65878/commits/ab9a1142a46b9347885a8a779618e88ae88367e0
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We change a few things here:

a) Create the local openvpn user and group so that openvpn can drop privileges.
This is not switched on by default.

b) Define an option to enable IP forwarding which would have to be defined
outside of the openvpn module.

c) Create a local state and runtime directories for anything openvpn might create (replay
persistence logs, current connections, etc).
---
 nixos/modules/services/networking/openvpn.nix | 167 ++++++++++++------
 1 file changed, 116 insertions(+), 51 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index cf3f79fc578f..3d3505819c92 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -1,20 +1,36 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
-
   cfg = config.services.openvpn;
 
-  inherit (pkgs) openvpn;
+  enable = cfg.servers != { };
+
+  inherit (lib)
+    mkIf mkOption mkRemovedOptionModule literalExample types
+    getAttr makeBinPath
+    concatStringsSep
+    optional optionalAttrs optionalString
+    listToAttrs mapAttrsFlatten nameValuePair;
+
+  inherit (pkgs) writeShellScript writeText;
 
   makeOpenVPNJob = cfg: name:
     let
-
       path = makeBinPath (getAttr "openvpn-${name}" config.systemd.services).path;
 
+      hasUpScript =
+        cfg.up != "" || cfg.updateResolvConf || updateResolved;
+
+      hasDownScript =
+        cfg.down != "" || cfg.updateResolvConf || updateResolved;
+
+      updateResolvConfBin = "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf";
+
+      updateResolved = config.services.resolved.enable;
+
+      updateResolvedBin = "${pkgs.update-systemd-resolved}/libexec/openvpn/update-systemd-resolved";
+
       upScript = ''
-        #! /bin/sh
         export PATH=${path}
 
         # For convenience in client scripts, extract the remote domain
@@ -22,52 +38,66 @@ let
         for var in ''${!foreign_option_*}; do
           x=(''${!var})
           if [ "''${x[0]}" = dhcp-option ]; then
-            if [ "''${x[1]}" = DOMAIN ]; then domain="''${x[2]}"
-            elif [ "''${x[1]}" = DNS ]; then nameserver="''${x[2]}"
+            if [ "''${x[1]}" = DOMAIN ]; then
+              domain="''${x[2]}"
+            elif [ "''${x[1]}" = DNS ]; then
+              nameserver="''${x[2]}"
             fi
           fi
         done
 
         ${cfg.up}
-        ${optionalString cfg.updateResolvConf
-           "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf"}
+
+        ${optionalString cfg.updateResolvConf updateResolvConfBin}
+        ${optionalString updateResolved updateResolvedBin}
       '';
 
       downScript = ''
-        #! /bin/sh
         export PATH=${path}
-        ${optionalString cfg.updateResolvConf
-           "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf"}
+
+        ${optionalString cfg.updateResolvConf updateResolvConfBin}
+        ${optionalString updateResolved updateResolvedBin}
+
         ${cfg.down}
       '';
 
-      configFile = pkgs.writeText "openvpn-config-${name}"
-        ''
-          errors-to-stderr
-          ${optionalString (cfg.up != "" || cfg.down != "" || cfg.updateResolvConf) "script-security 2"}
-          ${cfg.config}
-          ${optionalString (cfg.up != "" || cfg.updateResolvConf)
-              "up ${pkgs.writeScript "openvpn-${name}-up" upScript}"}
-          ${optionalString (cfg.down != "" || cfg.updateResolvConf)
-              "down ${pkgs.writeScript "openvpn-${name}-down" downScript}"}
-          ${optionalString (cfg.authUserPass != null)
-              "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
-                ${cfg.authUserPass.username}
-                ${cfg.authUserPass.password}
-              ''}"}
-        '';
-
-    in {
+      configFile = writeText "openvpn-config-${name}" ''
+        errors-to-stderr
+        ${optionalString (hasUpScript || hasDownScript) "script-security 2"}
+        ${cfg.config}
+        ${optionalString hasUpScript
+          "up ${writeShellScript "openvpn-${name}-up" upScript}"}
+        ${optionalString hasDownScript
+          "down ${writeShellScript "openvpn-${name}-down" downScript}"}
+        ${optionalString (cfg.authUserPass != null)
+          "auth-user-pass ${writeText "openvpn-credentials-${name}" ''
+            ${cfg.authUserPass.username}
+            ${cfg.authUserPass.password}
+          ''}"}
+      '';
+
+    in
+    {
       description = "OpenVPN instance ‘${name}’";
 
-      wantedBy = optional cfg.autoStart "multi-user.target";
+      wantedBy = optional cfg.autoStart "openvpn.target";
       after = [ "network.target" ];
 
-      path = [ pkgs.iptables pkgs.iproute2 pkgs.nettools ];
-
-      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
-      serviceConfig.Restart = "always";
-      serviceConfig.Type = "notify";
+      path = with pkgs; [ iptables iproute2 nettools ];
+
+      serviceConfig = {
+        ExecStart = concatStringsSep " " [
+          "@${pkgs.openvpn}/sbin/openvpn"
+          "openvpn"
+          "--suppress-timestamps"
+          "--config ${configFile}"
+        ];
+        Restart = "always";
+        Type = "notify";
+        RuntimeDirectory = "openvpn";
+        StateDirectory = "openvpn";
+        Slice = "openvpn.slice";
+      };
     };
 
 in
@@ -79,12 +109,20 @@ in
 
   ###### interface
 
-  options = {
+  options.services.openvpn = {
+
+    enableForwarding = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Set up IP forwarding on the host to allow reaching the network behind the host.
+      '';
+    };
 
-    services.openvpn.servers = mkOption {
-      default = {};
+    servers = mkOption {
+      default = { };
 
-      example = literalExpression ''
+      example = literalExample ''
         {
           server = {
             config = '''
@@ -125,18 +163,31 @@ in
       '';
 
       type = with types; attrsOf (submodule {
-
         options = {
-
           config = mkOption {
             type = types.lines;
             description = ''
               Configuration of this OpenVPN instance.  See
               <citerefentry><refentrytitle>openvpn</refentrytitle><manvolnum>8</manvolnum></citerefentry>
               for details.
+              </para><para>
+              To import an external config file, use the following definition:
+              <literal>config = "config /path/to/config.ovpn"</literal>
+            '';
+          };
 
+          settings = mkOption {
+            type = types.attrs;
+            default = { };
+            description = ''
+              Configuration of this OpenVPN instance.  See
+              <citerefentry><refentrytitle>openvpn</refentrytitle><manvolnum>8</manvolnum></citerefentry>
+              for details.
+              </para><para>
               To import an external config file, use the following definition:
               <literal>config = "config /path/to/config.ovpn"</literal>
+              </para><para>
+              An attrset with settings instead of plain text. Mutually exclusive with config.
             '';
           };
 
@@ -181,7 +232,6 @@ in
               WARNING: Using this option will put the credentials WORLD-READABLE in the Nix store!
             '';
             type = types.nullOr (types.submodule {
-
               options = {
                 username = mkOption {
                   description = "The username to store inside the credentials file.";
@@ -196,24 +246,39 @@ in
             });
           };
         };
-
       });
-
     };
-
   };
 
-
   ###### implementation
 
-  config = mkIf (cfg.servers != {}) {
-
+  config = mkIf enable {
     systemd.services = listToAttrs (mapAttrsFlatten (name: value: nameValuePair "openvpn-${name}" (makeOpenVPNJob value name)) cfg.servers);
 
-    environment.systemPackages = [ openvpn ];
+    systemd.targets.openvpn = {
+      description = "OpenVPN instances";
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    environment.systemPackages = with pkgs; [ openvpn ];
 
     boot.kernelModules = [ "tun" ];
 
+    boot.kernel.sysctl = mkIf cfg.enableForwarding ({
+      "net.ipv4.ip_forward" = true;
+    } // (optionalAttrs config.networking.enableIPv6 {
+      "net.ipv6.conf.all.forwarding" = true;
+    }));
+
+    users = {
+      users.openvpn = {
+        description = "OpenVPN";
+        isNormalUser = false;
+        isSystemUser = true;
+        group = "openvpn";
+      };
+
+      groups.openvpn = { };
+    };
   };
-
 }
