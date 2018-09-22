From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: modules: add spotifyd
Date: Sat, 22 Sep 2018 16:40:30 +0000
Message-ID: <47172.patch.2f74b96a8e4f@nixpkgs.nixlore.dev>
In-Reply-To: <47172@nixpkgs.nixlore.dev>
References: <47172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47172/commits/2f74b96a8e4fb7527be6c46be248b2a0c6d8329a
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 64 +++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 nixos/modules/services/audio/spotifyd.nix

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
new file mode 100644
index 000000000000..44c5925fc04c
--- /dev/null
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -0,0 +1,64 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.spotifyd;
+
+  configFile = writeFile "spotifyd.cfg" cfg.config;
+
+in {
+  options = {
+
+    services.spotifyd = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable spotifyd.
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.spotifyd;
+        defaultText = "pkgs.spotifyd";
+        description = "Spotifyd package to use.";
+      };
+
+      config = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Configuration of spotifyd. See https://github.com/Spotifyd/spotifyd#configuration";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.spotifyd = {
+      after = [ "network.target" ];
+      description = "Spotify daemon";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = "spotifyd";
+        Type = "forking";
+        ExecStart = "${cfg.package}/bin/spotifyd --config ${configFile}";
+      };
+    };
+
+    users = {
+      users.spotifyd = {
+        description = "spotifyd daemon user";
+        home = cfg.dataDir;
+        group = "spotifyd";
+      };
+      groups.spotifyd = {};
+    };
+  };
+
+}
+
