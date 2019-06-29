From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/synapse-bt: init
Date: Sat, 29 Jun 2019 08:06:28 +0000
Message-ID: <63916.patch.1da1d3097939@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916/commits/1da1d3097939e1007a9bb12496af6d52665a5ef3
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/torrent/synapse-bt.nix | 117 ++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/services/torrent/synapse-bt.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7a656a58e9c2..e1c566540c60 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -863,6 +863,7 @@
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
   ./services/torrent/rtorrent.nix
+  ./services/torrent/synapse-bt.nix
   ./services/torrent/transmission.nix
   ./services/ttys/getty.nix
   ./services/ttys/gpm.nix
diff --git a/nixos/modules/services/torrent/synapse-bt.nix b/nixos/modules/services/torrent/synapse-bt.nix
new file mode 100644
index 000000000000..135b21e1b975
--- /dev/null
+++ b/nixos/modules/services/torrent/synapse-bt.nix
@@ -0,0 +1,117 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.synapse-bt;
+  runtimeDirectory = "/run/synapse-bt";
+  stateDirectory = "/var/lib/synapse-bt";
+in {
+  options = {
+    services.synapse-bt = {
+      enable = mkEnableOption "the Synapse BitTorrent daemon";
+
+      user = mkOption {
+        type = types.str;
+        default = "synapse-bt";
+        description = ''
+          User under which synapse-bt will run.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "synapse-bt";
+        description = ''
+          Group under which synapse-bt will run.
+        '';
+      };
+
+      config = mkOption {
+        type = types.attrs;
+        default = {
+          disk.session = "${stateDirectory}/session";
+          disk.directory = "${stateDirectory}/downloads";
+        };
+        description = ''
+          Configuration for synapse.toml. See
+          <link xlink:href="https://github.com/Luminarys/synapse/blob/${pkgs.synapse-bt.version}/example_config.toml"/>
+          for options.
+
+          Warning: this file will be world-readable in the Nix store,
+          so any authentication setup should be set up in
+          <option>services.synapse-bt.extraConfigPath</option>.
+        '';
+        example = literalExample ''
+          {
+            port = 16943;
+            max_dl = 10;
+            rpc = {
+              port = 8412;
+              local = true;
+            };
+          }
+        '';
+      };
+
+      extraConfigPath = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = ''
+          Path to a TOML file that will be appended to the synapse.toml file defined in
+          <option>services.synapse-bt.config</option>.
+
+          This is intended to store authentication info for its RPC interface.
+        '';
+      };
+    };
+  };
+
+  config = let
+    configFile = pkgs.runCommand "synapse.toml" {
+      buildInputs = [ pkgs.remarshal ];
+    } ''
+      remarshal -if json -of toml \
+          < ${pkgs.writeText "synapse.json" (builtins.toJSON cfg.config)} \
+          > $out
+    '';
+  in mkIf cfg.enable {
+    users.users.synapse-bt = mkIf (cfg.user == "synapse-bt") { group = mkDefault cfg.group; };
+    users.groups.synapse-bt = mkIf (cfg.group == "synapse-bt") { };
+
+    # for sycli
+    environment.systemPackages = [ pkgs.synapse-bt ];
+
+    systemd.tmpfiles.rules = []
+      ++ optional
+        (hasAttrByPath [ "disk" "session" ] cfg.config)
+        "d ${cfg.config.disk.session} - ${cfg.user} ${cfg.group} - -"
+      ++ optional
+        (hasAttrByPath [ "disk" "directory" ] cfg.config)
+        "d ${cfg.config.disk.directory} - ${cfg.user} ${cfg.group} - -";
+
+    systemd.services.synapse-bt = {
+      description = "Synapse BitTorrent daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      preStart = ''
+        touch ${runtimeDirectory}/synapse.toml
+        chmod 600 ${runtimeDirectory}/synapse.toml
+        ${pkgs.coreutils}/bin/cat \
+            ${configFile} \
+            ${optionalString (cfg.extraConfigPath != null) cfg.extraConfigPath} \
+            > ${runtimeDirectory}/synapse.toml
+      '';
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        RuntimeDirectory = "synapse-bt";
+        ExecStart = ''
+          ${pkgs.synapse-bt}/bin/synapse -c ${runtimeDirectory}/synapse.toml
+        '';
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ tadeokondrak ];
+}
