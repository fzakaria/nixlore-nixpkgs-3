From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mycroft module
Date: Sat, 03 Mar 2018 14:20:09 +0000
Message-ID: <36248.patch.3e70bc537290@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248/commits/3e70bc537290905e2f18b3add4603d548022416d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/services/misc/mycroft.nix | 30 +++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/services/misc/mycroft.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3bb65c6b295a..f27cde73bf3d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -341,6 +341,7 @@
   ./services/misc/mesos-master.nix
   ./services/misc/mesos-slave.nix
   ./services/misc/mwlib.nix
+  ./services/misc/mycroft.nix
   ./services/misc/nix-daemon.nix
   ./services/misc/nix-gc.nix
   ./services/misc/nix-optimise.nix
diff --git a/nixos/modules/services/misc/mycroft.nix b/nixos/modules/services/misc/mycroft.nix
new file mode 100644
index 000000000000..375bc8156a25
--- /dev/null
+++ b/nixos/modules/services/misc/mycroft.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.mycroft;
+  uid = 9000;
+
+in {
+  meta.maintainers = with lib.maintainers; [ peterhoeg ];
+
+  options.services.mycroft = {
+    enable = lib.mkEnableOption "Mycroft AI";
+
+    applianceMode = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Run mycroft as a system-wide service. You probably only want to do this on purpose-built hardware like a Raspberry Pi or similar.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.pulseaudio.systemWide = lib.mkIf cfg.applianceMode true;
+
+    systemd = {
+      packages = with pkgs; [ mycroft ];
+      targets.mycroft.wantedBy = lib.mkIf cfg.applianceMode [ "multi-user.target" ];
+    };
+  };
+}
