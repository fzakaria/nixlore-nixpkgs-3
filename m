From: "Marco Orovecchia" <marco@orovecchia.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mindustry: init
Date: Mon, 20 Apr 2020 20:25:07 +0000
Message-ID: <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
In-Reply-To: <85634@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634/commits/90cb761dcae481145c5c9d55c9ca95c340f9361e
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/games/mindustry.nix | 115 +++++++++++++++++++++
 nixos/tests/mindustry.nix                  |  25 +++++
 3 files changed, 141 insertions(+)
 create mode 100644 nixos/modules/services/games/mindustry.nix
 create mode 100644 nixos/tests/mindustry.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7244a7e0a894..0c733a0aa5ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -331,6 +331,7 @@
   ./services/editors/emacs.nix
   ./services/editors/infinoted.nix
   ./services/games/factorio.nix
+  ./services/games/mindustry.nix
   ./services/games/minecraft-server.nix
   ./services/games/minetest-server.nix
   ./services/games/openarena.nix
diff --git a/nixos/modules/services/games/mindustry.nix b/nixos/modules/services/games/mindustry.nix
new file mode 100644
index 000000000000..066d2abd76fb
--- /dev/null
+++ b/nixos/modules/services/games/mindustry.nix
@@ -0,0 +1,115 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.mindustry;
+  name = "Mindustry";
+
+  serverConfig = {
+    name = cfg.game-name;
+    port = (toString cfg.port);
+  } // cfg.extraConfig;
+  serverConfigCommands = (attrsets.mapAttrsToList (k: v:
+    "config ${k} ${if builtins.isBool v then boolToString v else toString v}")
+    serverConfig);
+  serverCommands = cfg.extraCommands ++ serverConfigCommands
+    ++ [ "host ${cfg.game-map} ${cfg.game-mode}" ];
+in {
+  options = {
+    services.mindustry = {
+      enable = mkEnableOption name;
+      package = mkOption {
+        type = types.package;
+        default = pkgs.mindustry-server;
+        defaultText = "pkgs.mindustry-server";
+        description = ''
+          Mindustry server package to use.
+        '';
+      };
+      port = mkOption {
+        type = types.int;
+        default = 6567;
+        description = ''
+          The port to host on.
+        '';
+      };
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to open ports in the firewall for the server.
+        '';
+      };
+      game-mode = mkOption {
+        type = types.nullOr types.str;
+        default = "";
+        description = ''
+          The gamemode that mindustry-server should host. Leaving both game-mode and game-map empty results in a random survival map.
+        '';
+      };
+      game-map = mkOption {
+        type = types.nullOr types.str;
+        default = "";
+        description = ''
+          The map that mindustry-server should host. Leaving both game-mode and game-map empty results in a random survival map.
+        '';
+      };
+      game-name = mkOption {
+        type = types.str;
+        default = "Mindustry";
+        description = ''
+          The server name as displayed on clients.
+        '';
+      };
+      extraCommands = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "playerlimit 8" "reloadmaps" ];
+        description = ''
+          Extra commands passed to mindustry-server.
+
+          A list of all commands for the current version of mindustry-server can be found via
+          <programlisting language="bash"><![CDATA[mindustry-server help]]></programlisting>
+        '';
+      };
+      extraConfig = mkOption {
+        type = types.attrs;
+        default = { };
+        example = {
+          enableVotekick = true;
+          socketInput = true;
+        };
+        description = ''
+         Extra game configuration passed to mindustry-server via the config argument.
+
+         A list of all game configuration for the current version of mindustry-server can be found via
+         <programlisting language="bash"><![CDATA[mindustry-server config]]></programlisting>
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.mindustry = {
+      description = "Mindustry headless server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        Restart = "always";
+        DynamicUser = true;
+        StateDirectory = "mindustry";
+        WorkingDirectory = "/var/lib/mindustry";
+        ExecStart = toString [
+          "${cfg.package}/bin/mindustry-server"
+          (builtins.concatStringsSep "," serverCommands)
+        ];
+      };
+    };
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+      allowedUDPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ oro ];
+}
diff --git a/nixos/tests/mindustry.nix b/nixos/tests/mindustry.nix
new file mode 100644
index 000000000000..238f56b75be2
--- /dev/null
+++ b/nixos/tests/mindustry.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "mindustry";
+  meta = with pkgs.stdenv.lib.maintainers; { maintainers = [ oro ]; };
+
+  nodes = {
+    server = { ... }: {
+      services.mindustry = {
+        enable = true;
+        extraConfig.socketInput = true;
+      };
+    };
+  };
+
+  testScript = ''
+    server.start()
+    with subtest("should start mindustry service"):
+        server.wait_for_unit("mindustry.service")
+        server.wait_for_open_port(6567)
+
+    with subtest("should display version"):
+        server.succeed('echo "version" | nc -w1 127.0.0.1 6859')
+        server.succeed('journalctl -u mindustry | grep -q -i "${pkgs.mindustry-server.version}"')
+  '';
+
+})
