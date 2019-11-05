From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dnscrypt-proxy2: update service options
Date: Tue, 05 Nov 2019 04:03:48 +0000
Message-ID: <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
In-Reply-To: <72815@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815/commits/a0aadceb767609f368d466fd18c5c3888022727b
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove package option, which seems to have been the only blocker to
merging NixOS/nixpkgs#48289.
- Add configFile option as an alternative to translating toml/nix.
---
 .../services/networking/dnscrypt-proxy2.nix   | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
index d71d97c214ff..f2cbc737117d 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy2.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy2.nix
@@ -12,7 +12,7 @@ in
 
 {
   options.services.dnscrypt-proxy2 = {
-    enable = mkEnableOption "dnscrypt-proxy";
+    enable = mkEnableOption "dnscrypt-proxy2";
 
     config = mkOption {
       description = ''
@@ -30,27 +30,46 @@ in
         }
       '';
       type = types.attrs;
+      default = {};
     };
 
-    package = mkOption {
-      default = pkgs.dnscrypt-proxy2;
+    configFile = mkOption {
       description = ''
-        dnscrypt-proxy2 package to use.
+        Path to TOML config file. See: https://git.io/fxBne
       '';
-      type = types.package;
+      example = literalExample "/etc/dnscrypt-proxy/dnscrypt-proxy.toml";
+      type = types.nullOr types.path;
+      default = null;
     };
   };
 
   config = mkIf cfg.enable {
+    assertions = [{
+      assertion = (
+        (cfg.config == {} -> cfg.configFile != null) &&
+        (cfg.configFile != null -> cfg.config == {})
+      );
+      message  = ''
+        Please specify either
+        'services.dnscrypt-proxy2.config' or
+        'services.dnscrypt-proxy2.configFile'.
+      '';
+    }];
+
     networking.nameservers = lib.mkDefault [ "127.0.0.1" ];
 
-    systemd.services.dnscrypt-proxy2 = {
+    systemd.services.dnscrypt-proxy2 = let
+      configuration = if cfg.configFile == null
+                      then toml
+                      else cfg.configFile;
+    in
+    {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         DynamicUser = true;
-        ExecStart = "${cfg.package}/bin/dnscrypt-proxy -config ${toml}";
+        ExecStart = "${pkgs.dnscrypt-proxy2}/bin/dnscrypt-proxy -config ${configuration}";
       };
     };
   };
