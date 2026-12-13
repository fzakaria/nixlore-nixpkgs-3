From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/rayfish: init
Date: Sun, 13 Dec 2026 11:38:15 +0000
Message-ID: <601808.patch.0850ba822fef@nixpkgs.nixlore.dev>
In-Reply-To: <601808@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808/commits/0850ba822fef5e0930bfe4d4d124319715028724
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113815.7zQ5j5GOnUht0jQgVX4FHNgidneVhHeVQ_93vYB1bUg@z>

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/rayfish.nix | 71 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/services/networking/rayfish.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..9ce3af97b824 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1445,6 +1445,7 @@
   ./services/networking/radicale.nix
   ./services/networking/radvd.nix
   ./services/networking/rathole.nix
+  ./services/networking/rayfish.nix
   ./services/networking/rdnssd.nix
   ./services/networking/realm.nix
   ./services/networking/redsocks.nix
diff --git a/nixos/modules/services/networking/rayfish.nix b/nixos/modules/services/networking/rayfish.nix
new file mode 100644
index 000000000000..628a5ae2b855
--- /dev/null
+++ b/nixos/modules/services/networking/rayfish.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.rayfish;
+  exe = lib.getExe cfg.package;
+  inherit (config.networking) resolvconf;
+in
+{
+  options.services.rayfish = {
+    enable = lib.mkEnableOption "Rayfish P2P mesh VPN daemon";
+
+    package = lib.mkPackageOption pkgs "rayfish" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to trust the `rayfish0` mesh interface in the firewall and set
+        reverse path filtering to loose (`networking.firewall.checkReversePath = "loose"`).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Rayfish sets non-secret config paths to root:rayfish (0750) when this group exists
+    users.groups.rayfish = { };
+
+    systemd.services.rayfish = {
+      description = "Rayfish P2P mesh VPN daemon";
+      # Stop rayfish before network managers shut down so it can hand DNS back cleanly
+      after = [
+        "network-pre.target"
+        "network-online.target"
+        "NetworkManager.service"
+        "systemd-resolved.service"
+      ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path =
+        (with pkgs; [
+          iproute2
+          iptables
+          nftables
+        ])
+        ++ lib.optional resolvconf.enable resolvconf.package;
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${exe} daemon";
+        ExecStopPost = "-${exe} daemon --cleanup";
+        Restart = "on-failure";
+        RestartSec = 5;
+        TimeoutStopSec = 20;
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      checkReversePath = lib.mkDefault "loose";
+      trustedInterfaces = [ "rayfish0" ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ malix ];
+}
