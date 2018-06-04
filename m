From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] znc: better legacy options detachement
Date: Mon, 04 Jun 2018 22:57:08 +0000
Message-ID: <41467.patch.6ae91d2d7c1f@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/6ae91d2d7c1f175ababcadf146148415c230e054
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use import instead of submodule to be able to put all legacy stuff
into own file
- Don't ignore old zncConf string, properly set default priorities
---
 .../services/networking/znc/default.nix       |  54 +----
 .../modules/services/networking/znc/opts.nix  | 221 +++++++++++-------
 2 files changed, 142 insertions(+), 133 deletions(-)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 5220a29d7166..7ca6802a7d9c 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -66,6 +66,10 @@ in
 
 {
 
+  imports = [
+    ./opts.nix
+  ];
+
   options = {
     services.znc = {
       enable = mkOption {
@@ -125,27 +129,6 @@ in
         '';
       };
 
-      zncConf = mkOption {
-        default = "";
-        example = "See: http://wiki.znc.in/Configuration";
-        type = types.lines;
-        description = ''
-          Config file as generated with `znc --makeconf` to use for the whole ZNC configuration.
-          If specified, `confOptions` will be ignored, and this value, as-is, will be used.
-          If left empty, a conf file with default values will be used.
-        '';
-      };
-
-      confOptions = mkOption {
-        type = types.submodule (import ./opts.nix);
-        example = literalExample ''
-
-        '';
-        description = ''
-          The full legacy config style which isn't as flexible as the new one
-        '';
-      };
-
       modulePackages = mkOption {
         type = types.listOf types.package;
         default = [ ];
@@ -190,35 +173,10 @@ in
     };
 
     services.znc = {
-      config = let c = cfg.confOptions; in {
+      config = {
         Version = (builtins.parseDrvName pkgs.znc.name).version;
-        LoadModule = c.modules;
-        Listener.l = {
-          Port = c.port;
-          IPv4 = true;
-          IPv6 = true;
-          SSL = c.useSSL;
-        };
-        User.${c.userName} = {
-          Admin = mkDefault true;
-          Nick = mkDefault c.nick;
-          AltNick = mkDefault "${c.nick}_";
-          Ident = mkDefault c.nick;
-          RealName = mkDefault c.nick;
-          LoadModule = mkDefault c.userModules;
-          Network = mapAttrs (name: net: {
-            LoadModule = mkDefault net.modules;
-            Server = mkDefault "${net.server} ${optionalString net.useSSL "+"}${toString net.port} ${net.password}";
-            Chan = mkDefault (optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = {}; } //
-              listToAttrs (map (n: nameValuePair n {}) net.channels));
-            extraConfig = (if net.extraConf == "" then null else net.extraConf);
-          }) c.networks;
-          extraConfig = mkDefault ([
-            c.passBlock
-          ] ++ optional (c.extraZncConf != "") c.extraZncConf);
-        };
       };
-      configFile = pkgs.writeText "znc.conf" (semanticToString cfg.config);
+      configFile = mkDefault (pkgs.writeText "znc.conf" (semanticToString cfg.config));
     };
 
     systemd.services.znc = {
diff --git a/nixos/modules/services/networking/znc/opts.nix b/nixos/modules/services/networking/znc/opts.nix
index 5c00a156ffc5..4060157b1066 100644
--- a/nixos/modules/services/networking/znc/opts.nix
+++ b/nixos/modules/services/networking/znc/opts.nix
@@ -1,8 +1,11 @@
-{ lib, ... }:
+{ pkgs, lib, config, ... }:
 
 with lib;
 
 let
+
+  cfg = config.services.znc;
+
   networkOpts.options = {
     server = mkOption {
       type = types.str;
@@ -102,105 +105,153 @@ in
 
 {
 
-  options = {
-    modules = mkOption {
-      type = types.listOf types.str;
-      default = [ "webadmin" "adminlog" ];
-      example = [ "partyline" "webadmin" "adminlog" "log" ];
-      description = ''
-        A list of modules to include in the `znc.conf` file.
-      '';
-    };
+  options.services.znc = {
 
-    userModules = mkOption {
-      type = types.listOf types.str;
-      default = [ "chansaver" "controlpanel" ];
-      example = [ "chansaver" "controlpanel" "fish" "push" ];
+    zncConf = mkOption {
+      default = "";
+      example = "See: http://wiki.znc.in/Configuration";
+      type = types.lines;
       description = ''
-        A list of user modules to include in the `znc.conf` file.
+        Config file as generated with `znc --makeconf` to use for the whole ZNC configuration.
+        If specified, `confOptions` will be ignored, and this value, as-is, will be used.
+        If left empty, a conf file with default values will be used.
       '';
     };
 
-    userName = mkOption {
-      default = "znc";
-      example = "johntron";
-      type = types.string;
-      description = ''
-        The user name used to log in to the ZNC web admin interface.
-      '';
-    };
+    confOptions = {
+      modules = mkOption {
+        type = types.listOf types.str;
+        default = [ "webadmin" "adminlog" ];
+        example = [ "partyline" "webadmin" "adminlog" "log" ];
+        description = ''
+          A list of modules to include in the `znc.conf` file.
+        '';
+      };
 
-    networks = mkOption {
-      default = { };
-      type = with types; attrsOf (submodule networkOpts);
-      description = ''
-        IRC networks to connect the user to.
-      '';
-      example = {
-        "freenode" = {
-          server = "chat.freenode.net";
-          port = 6697;
-          useSSL = true;
-          modules = [ "simple_away" ];
-        };
+      userModules = mkOption {
+        type = types.listOf types.str;
+        default = [ "chansaver" "controlpanel" ];
+        example = [ "chansaver" "controlpanel" "fish" "push" ];
+        description = ''
+          A list of user modules to include in the `znc.conf` file.
+        '';
       };
-    };
 
-    nick = mkOption {
-      default = "znc-user";
-      example = "john";
-      type = types.string;
-      description = ''
-        The IRC nick.
-      '';
-    };
+      userName = mkOption {
+        default = "znc";
+        example = "johntron";
+        type = types.string;
+        description = ''
+          The user name used to log in to the ZNC web admin interface.
+        '';
+      };
 
-    passBlock = mkOption {
-      example = literalExample ''
-        # password "nixospass"
-        Pass.password = {
-          Method = "sha256";
-          Hash = "e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93";
-          Salt = "l5Xryew4g*!oa(ECfX2o";
+      networks = mkOption {
+        default = { };
+        type = with types; attrsOf (submodule networkOpts);
+        description = ''
+          IRC networks to connect the user to.
+        '';
+        example = {
+          "freenode" = {
+            server = "chat.freenode.net";
+            port = 6697;
+            useSSL = true;
+            modules = [ "simple_away" ];
+          };
         };
+      };
 
-        # Or as returned by `znc --makepass` also works:
-        <Pass password>
-          Method = sha256
-          Hash = e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93
-          Salt = l5Xryew4g*!oa(ECfX2o
-        </Pass>
-      '';
-      type = types.string;
-      description = ''
-        Generate with `nix-shell -p znc --command "znc --makepass"`.
-        This is the password used to log in to the ZNC web admin interface.
-      '';
-    };
+      nick = mkOption {
+        default = "znc-user";
+        example = "john";
+        type = types.string;
+        description = ''
+          The IRC nick.
+        '';
+      };
 
-    port = mkOption {
-      default = 5000;
-      example = 5000;
-      type = types.int;
-      description = ''
-        Specifies the port on which to listen.
-      '';
-    };
+      passBlock = mkOption {
+        example = literalExample ''
+          # password "nixospass"
+          Pass.password = {
+            Method = "sha256";
+            Hash = "e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93";
+            Salt = "l5Xryew4g*!oa(ECfX2o";
+          };
 
-    useSSL = mkOption {
-      default = true;
-      type = types.bool;
-      description = ''
-        Indicates whether the ZNC server should use SSL when listening on the specified port. A self-signed certificate will be generated.
-      '';
+          # Or as returned by `znc --makepass` also works:
+          <Pass password>
+            Method = sha256
+            Hash = e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93
+            Salt = l5Xryew4g*!oa(ECfX2o
+          </Pass>
+        '';
+        type = types.string;
+        description = ''
+          Generate with `nix-shell -p znc --command "znc --makepass"`.
+          This is the password used to log in to the ZNC web admin interface.
+        '';
+      };
+
+      port = mkOption {
+        default = 5000;
+        example = 5000;
+        type = types.int;
+        description = ''
+          Specifies the port on which to listen.
+        '';
+      };
+
+      useSSL = mkOption {
+        default = true;
+        type = types.bool;
+        description = ''
+          Indicates whether the ZNC server should use SSL when listening on the specified port. A self-signed certificate will be generated.
+        '';
+      };
+
+      extraZncConf = mkOption {
+        default = "";
+        type = types.lines;
+        description = ''
+          Extra config to `znc.conf` file.
+        '';
+      };
     };
+  };
 
-    extraZncConf = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Extra config to `znc.conf` file.
-      '';
+  config = {
+    services.znc = {
+      config = let c = cfg.confOptions; in {
+        LoadModule = c.modules;
+        Listener.l = {
+          Port = c.port;
+          IPv4 = true;
+          IPv6 = true;
+          SSL = c.useSSL;
+        };
+        User.${c.userName} = {
+          Admin = mkDefault true;
+          Nick = mkDefault c.nick;
+          AltNick = mkDefault "${c.nick}_";
+          Ident = mkDefault c.nick;
+          RealName = mkDefault c.nick;
+          LoadModule = mkDefault c.userModules;
+          Network = mapAttrs (name: net: {
+            LoadModule = mkDefault net.modules;
+            Server = mkDefault "${net.server} ${optionalString net.useSSL "+"}${toString net.port} ${net.password}";
+            Chan = mkDefault (optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = {}; } //
+              listToAttrs (map (n: nameValuePair n {}) net.channels));
+            extraConfig = (if net.extraConf == "" then null else net.extraConf);
+          }) c.networks;
+          extraConfig = mkDefault ([
+            c.passBlock
+          ] ++ optional (c.extraZncConf != "") c.extraZncConf);
+        };
+      };
+      # If the zncConf string is set, it should override the default semantic config option
+      configFile = mkIf (cfg.zncConf != "") (mkOverride 999 (pkgs.writeText "znc.conf" cfg.zncConf));
     };
   };
 }
