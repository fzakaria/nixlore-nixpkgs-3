From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] Move around confOptions
Date: Mon, 04 Jun 2018 22:57:09 +0000
Message-ID: <41467.patch.db2ad67ab61a@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/db2ad67ab61a4f7721896fd8cfc8ab53e99c6adf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/znc/opts.nix  | 208 +++++++++---------
 1 file changed, 108 insertions(+), 100 deletions(-)

diff --git a/nixos/modules/services/networking/znc/opts.nix b/nixos/modules/services/networking/znc/opts.nix
index 4060157b1066..874d859cddbf 100644
--- a/nixos/modules/services/networking/znc/opts.nix
+++ b/nixos/modules/services/networking/znc/opts.nix
@@ -6,6 +6,109 @@ let
 
   cfg = config.services.znc;
 
+
+  conf.options = {
+    modules = mkOption {
+      type = types.listOf types.str;
+      default = [ "webadmin" "adminlog" ];
+      example = [ "partyline" "webadmin" "adminlog" "log" ];
+      description = ''
+        A list of modules to include in the `znc.conf` file.
+      '';
+    };
+
+    userModules = mkOption {
+      type = types.listOf types.str;
+      default = [ "chansaver" "controlpanel" ];
+      example = [ "chansaver" "controlpanel" "fish" "push" ];
+      description = ''
+        A list of user modules to include in the `znc.conf` file.
+      '';
+    };
+
+    userName = mkOption {
+      default = "znc";
+      example = "johntron";
+      type = types.string;
+      description = ''
+        The user name used to log in to the ZNC web admin interface.
+      '';
+    };
+
+    networks = mkOption {
+      default = { };
+      type = with types; attrsOf (submodule networkOpts);
+      description = ''
+        IRC networks to connect the user to.
+      '';
+      example = {
+        "freenode" = {
+          server = "chat.freenode.net";
+          port = 6697;
+          useSSL = true;
+          modules = [ "simple_away" ];
+        };
+      };
+    };
+
+    nick = mkOption {
+      default = "znc-user";
+      example = "john";
+      type = types.string;
+      description = ''
+        The IRC nick.
+      '';
+    };
+
+    passBlock = mkOption {
+      example = literalExample ''
+        # password "nixospass"
+        Pass.password = {
+          Method = "sha256";
+          Hash = "e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93";
+          Salt = "l5Xryew4g*!oa(ECfX2o";
+        };
+
+        # Or as returned by `znc --makepass` also works:
+        <Pass password>
+          Method = sha256
+          Hash = e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93
+          Salt = l5Xryew4g*!oa(ECfX2o
+        </Pass>
+      '';
+      type = types.string;
+      description = ''
+        Generate with `nix-shell -p znc --command "znc --makepass"`.
+        This is the password used to log in to the ZNC web admin interface.
+      '';
+    };
+
+    port = mkOption {
+      default = 5000;
+      example = 5000;
+      type = types.int;
+      description = ''
+        Specifies the port on which to listen.
+      '';
+    };
+
+    useSSL = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Indicates whether the ZNC server should use SSL when listening on the specified port. A self-signed certificate will be generated.
+      '';
+    };
+
+    extraZncConf = mkOption {
+      default = "";
+      type = types.lines;
+      description = ''
+        Extra config to `znc.conf` file.
+      '';
+    };
+  };
+
   networkOpts.options = {
     server = mkOption {
       type = types.str;
@@ -118,106 +221,11 @@ in
       '';
     };
 
-    confOptions = {
-      modules = mkOption {
-        type = types.listOf types.str;
-        default = [ "webadmin" "adminlog" ];
-        example = [ "partyline" "webadmin" "adminlog" "log" ];
-        description = ''
-          A list of modules to include in the `znc.conf` file.
-        '';
-      };
-
-      userModules = mkOption {
-        type = types.listOf types.str;
-        default = [ "chansaver" "controlpanel" ];
-        example = [ "chansaver" "controlpanel" "fish" "push" ];
-        description = ''
-          A list of user modules to include in the `znc.conf` file.
-        '';
-      };
-
-      userName = mkOption {
-        default = "znc";
-        example = "johntron";
-        type = types.string;
-        description = ''
-          The user name used to log in to the ZNC web admin interface.
-        '';
-      };
-
-      networks = mkOption {
-        default = { };
-        type = with types; attrsOf (submodule networkOpts);
-        description = ''
-          IRC networks to connect the user to.
-        '';
-        example = {
-          "freenode" = {
-            server = "chat.freenode.net";
-            port = 6697;
-            useSSL = true;
-            modules = [ "simple_away" ];
-          };
-        };
-      };
-
-      nick = mkOption {
-        default = "znc-user";
-        example = "john";
-        type = types.string;
-        description = ''
-          The IRC nick.
-        '';
-      };
-
-      passBlock = mkOption {
-        example = literalExample ''
-          # password "nixospass"
-          Pass.password = {
-            Method = "sha256";
-            Hash = "e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93";
-            Salt = "l5Xryew4g*!oa(ECfX2o";
-          };
-
-          # Or as returned by `znc --makepass` also works:
-          <Pass password>
-            Method = sha256
-            Hash = e2ce303c7ea75c571d80d8540a8699b46535be6a085be3414947d638e48d9e93
-            Salt = l5Xryew4g*!oa(ECfX2o
-          </Pass>
-        '';
-        type = types.string;
-        description = ''
-          Generate with `nix-shell -p znc --command "znc --makepass"`.
-          This is the password used to log in to the ZNC web admin interface.
-        '';
-      };
-
-      port = mkOption {
-        default = 5000;
-        example = 5000;
-        type = types.int;
-        description = ''
-          Specifies the port on which to listen.
-        '';
-      };
-
-      useSSL = mkOption {
-        default = true;
-        type = types.bool;
-        description = ''
-          Indicates whether the ZNC server should use SSL when listening on the specified port. A self-signed certificate will be generated.
-        '';
-      };
-
-      extraZncConf = mkOption {
-        default = "";
-        type = types.lines;
-        description = ''
-          Extra config to `znc.conf` file.
-        '';
-      };
+    confOptions = mkOption {
+      type = types.submodule conf;
+      description = ''
+        Legacy options
+      '';
     };
   };
 
