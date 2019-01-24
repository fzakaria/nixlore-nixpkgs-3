From: "hyperfekt" <adni.online@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spotify: init This module enables local track sync via LAN.
Date: Thu, 24 Jan 2019 13:17:36 +0000
Message-ID: <54538.patch.7b079eab58fb@nixpkgs.nixlore.dev>
In-Reply-To: <54538@nixpkgs.nixlore.dev>
References: <54538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54538/commits/7b079eab58fb1cd1f4aafd7742ba9923e6fcf272
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/spotify.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 nixos/modules/programs/spotify.nix

diff --git a/nixos/modules/programs/spotify.nix b/nixos/modules/programs/spotify.nix
new file mode 100644
index 000000000000..2b5563431ff6
--- /dev/null
+++ b/nixos/modules/programs/spotify.nix
@@ -0,0 +1,32 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.spotify;
+
+  localDiscoveryPort = 57621;
+in
+{
+  options.programs.spotify = {
+    enable = mkEnableOption ''
+      The first party client for the Spotify music streaming service.
+    '';
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.spotify;
+      defaultText = "pkgs.spotify";
+      description = ''
+        The Spotify client package to be used.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Needed to sync local tracks with devices in the LAN.
+    networking.firewall.allowedTCPPorts = [ localDiscoveryPort ];
+  };
+}
