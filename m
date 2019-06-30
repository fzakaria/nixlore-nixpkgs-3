From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Sun, 30 Jun 2019 05:14:04 +0000
Message-ID: <63916.c507008434@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#issuecomment-507008434
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the change I want to make but I'm not sure about, since I haven't seen anything similar in any other NixOS modules:

It'd make it so just setting `services.synapse-bt.enable = true;` would start without configuration.
```diff
diff --git a/nixos/modules/services/torrent/synapse-bt.nix b/nixos/modules/services/torrent/synapse-bt.nix
index e01f0d1a126..b282f4d3d37 100644
--- a/nixos/modules/services/torrent/synapse-bt.nix
+++ b/nixos/modules/services/torrent/synapse-bt.nix
@@ -28,7 +28,10 @@ in {
 
       config = mkOption {
         type = types.attrs;
-        default = {};
+        default = {
+          disk.session = "${stateDirectory}/session";
+          disk.directory = "${stateDirectory}/downloads";
+        };
         description = ''
           Configuration for synapse.toml. See
           <link xlink:href="https://github.com/Luminarys/synapse/blob/${pkgs.synapse-bt.version}/example_config.toml"/>
@@ -71,7 +74,7 @@ in {
     '';
   in mkIf cfg.enable {
     users.users.synapse-bt = mkIf (cfg.user == "synapse-bt") { group = mkDefault "synapse-bt"; };
-    users.groups.synapse-bt = mkIf (cfg.group == "synapse-bt") {};
+    users.groups.synapse-bt = mkIf (cfg.group == "synapse-bt") { };
 
     # for sycli
     environment.systemPackages = [ pkgs.synapse-bt ];
@@ -80,20 +83,28 @@ in {
       description = "Synapse BitTorrent daemon";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      preStart = mkIf (cfg.extraConfigPath != null) ''
+      preStart = ''
         touch ${stateDirectory}/synapse.toml
         chmod 600 ${stateDirectory}/synapse.toml
         ${pkgs.coreutils}/bin/cat \
             ${configFile} \
-            ${cfg.extraConfigPath} \
+            ${optionalString (cfg.extraConfigPath != null) cfg.extraConfigPath} \
             > ${stateDirectory}/synapse.toml
+        ${optionalString
+          (hasAttrByPath [ "disk" "session" ] cfg.config
+          && cfg.config.disk.session == "${stateDirectory}/session")
+          "mkdir -p ${stateDirectory}/session"}
+        ${optionalString
+          (hasAttrByPath [ "disk" "directory" ] cfg.config
+          && cfg.config.disk.directory == "${stateDirectory}/downloads")
+          "mkdir -p ${stateDirectory}/downloads"}
       '';
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
         StateDirectory = "synapse-bt";
         ExecStart = ''
-          ${pkgs.synapse-bt}/bin/synapse -c ${if cfg.extraConfigPath != null then "${stateDirectory}/synapse.toml" else configFile}
+          ${pkgs.synapse-bt}/bin/synapse -c ${stateDirectory}/synapse.toml
         '';
       };
     };
```
