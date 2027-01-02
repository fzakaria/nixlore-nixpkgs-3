From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/cast-helper: add module
Date: Sat, 02 Jan 2027 12:25:30 +0000
Message-ID: <610529.patch.56e8dded6909@nixpkgs.nixlore.dev>
In-Reply-To: <610529@nixpkgs.nixlore.dev>
References: <610529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610529/commits/56e8dded69099343b1cc389302132c39397a1f41
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/misc/cast-helper.nix | 49 +++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/services/misc/cast-helper.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 63083c742b81..f07b7781a65e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -896,6 +896,7 @@
   ./services/misc/blenderfarm.nix
   ./services/misc/calibre-server.nix
   ./services/misc/canto-daemon.nix
+  ./services/misc/cast-helper.nix
   ./services/misc/castsponsorskip.nix
   ./services/misc/cfdyndns.nix
   ./services/misc/cgminer.nix
diff --git a/nixos/modules/services/misc/cast-helper.nix b/nixos/modules/services/misc/cast-helper.nix
new file mode 100644
index 000000000000..2213c4f82803
--- /dev/null
+++ b/nixos/modules/services/misc/cast-helper.nix
@@ -0,0 +1,49 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.cast-helper;
+  airPlayPorts = {
+    from = 47840;
+    to = 47849;
+  };
+in
+{
+  options.services.cast-helper = {
+    enable = lib.mkEnableOption "cast-helper, casting from this desktop to Chromecast, AirPlay, DLNA and Sonos devices";
+
+    airPlayEnable = lib.mkEnableOption "AirPlay mirroring (through doubletake) and its firewall ports";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.cast-helper.override { withAirPlay = cfg.airPlayEnable; };
+      defaultText = lib.literalExpression "pkgs.cast-helper.override { withAirPlay = config.services.cast-helper.airPlayEnable; }";
+      description = "The cast-helper package to use.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+    ]
+    ++ lib.optional cfg.airPlayEnable pkgs.doubletake;
+
+    # Chromecast and AirPlay devices are found through Avahi.
+    services.avahi.enable = true;
+
+    networking.firewall = {
+      # The file server that the devices fetch files from.
+      allowedTCPPorts = [ 47830 ];
+      # Answers to the search for DLNA and Sonos devices.
+      allowedUDPPorts = [ 47831 ];
+      allowedTCPPortRanges = lib.optional cfg.airPlayEnable airPlayPorts;
+      allowedUDPPortRanges = lib.optional cfg.airPlayEnable airPlayPorts;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ MuntasirSZN ];
+}
