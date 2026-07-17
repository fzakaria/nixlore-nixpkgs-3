From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/isponsorblocktv: init module
Date: Fri, 17 Jul 2026 19:49:13 +0000
Message-ID: <543034.patch.996e94a2f863@nixpkgs.nixlore.dev>
In-Reply-To: <543034@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034/commits/996e94a2f863ab95e878a63eeb5f3a717f7e741e
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/isponsorblocktv.nix   | 140 ++++++++++++++++++
 3 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/networking/isponsorblocktv.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4db3c192897..3e7a55264460 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -247,6 +247,8 @@
 
 - [ollaya](https://ollaya.dev), a server for local decision models, with an Ollama-style CLI and a TypeSafe-compatible API. Available as [services.ollaya](#opt-services.ollaya.enable).
 
+- [isponsorblocktv](https://github.com/dmunozv04/iSponsorBlockTV), an application that connects to your YouTube TV app and automatically skips segments (like Sponsors or intros) in YouTube videos using the SponsorBlock API. Available as [services.isponsorblocktv](#opt-services.isponsorblocktv.enable), which adds a dedicated user and group, a systemd service for the main program, and its setup script `isponsorblocktv-setup` package, which needs to be run manually. See [upstream usage doc](https://github.com/dmunozv04/iSponsorBlockTV#usage)
+
 - [Spotify Soloist](https://developer.spotify.com/documentation/soloist), a headless Spotify Connect client. Available as [services.soloist](#opt-services.soloist.enable).
 
 - [MeshLLM](https://github.com/Mesh-LLM/mesh-llm), which pools spare GPU capacity to run LLMs across machines. Available as [services.mesh-llm](#opt-services.mesh-llm.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cec0b41d2ca9..063cb235f5d9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1320,6 +1320,7 @@
   ./services/networking/ircd-hybrid/default.nix
   ./services/networking/iscsi/initiator.nix
   ./services/networking/iscsi/target.nix
+  ./services/networking/isponsorblocktv.nix
   ./services/networking/ivpn.nix
   ./services/networking/iwd.nix
   ./services/networking/jibri/default.nix
diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
new file mode 100644
index 000000000000..f5afe1145c2d
--- /dev/null
+++ b/nixos/modules/services/networking/isponsorblocktv.nix
@@ -0,0 +1,140 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.isponsorblocktv;
+  systemd-run = lib.getExe' pkgs.systemd "systemd-run";
+  isponsorblocktv-pkg = lib.getExe cfg.package;
+  # The setup package needs to be run manually. See https://github.com/dmunozv04/iSponsorBlockTV#usage
+  isponsorblocktv-setup = ''
+    exec ${systemd-run} \
+      --pty \
+      --wait \
+      --unit=isponsorblocktv-setup \
+      --description="iSponsorBlockTV CLI configurator" \
+      --property=User=isponsorblocktv \
+      --property=Group=isponsorblocktv \
+      --property=WorkingDirectory=/var/lib/isponsorblocktv \
+      --property=StateDirectory=isponsorblocktv \
+      --property=StateDirectoryMode=0700 \
+      --property=ReadWritePaths=/var/lib/isponsorblocktv \
+      --property=ProtectSystem=strict \
+      --property=ProtectHome=yes \
+      --property=PrivateTmp=yes \
+      --property=PrivateDevices=yes \
+      --property=NoNewPrivileges=yes \
+      --property=CapabilityBoundingSet= \
+      --property=AmbientCapabilities= \
+      --property=SystemCallFilter=@system-service \
+      --property=SystemCallArchitectures=native \
+      --property=ProtectKernelTunables=yes \
+      --property=ProtectKernelModules=yes \
+      --property=ProtectKernelLogs=yes \
+      --property=ProtectClock=yes \
+      --property=ProtectControlGroups=yes \
+      --property=RestrictNamespaces=yes \
+      --property=LockPersonality=yes \
+      --property=MemoryDenyWriteExecute=yes \
+      --property=RestrictRealtime=yes \
+      --property=RestrictSUIDSGID=yes \
+      --property=RemoveIPC=yes \
+      --property=UMask=0066 \
+      --property=RestrictAddressFamilies=AF_INET \
+      --property=RestrictAddressFamilies=AF_INET6 \
+      --property=Conflicts=isponsorblocktv.service \
+      -- \
+      ${isponsorblocktv-pkg} --setup --data /var/lib/isponsorblocktv
+  '';
+in
+{
+  options.services.isponsorblocktv = {
+    enable = lib.mkEnableOption "isponsorblocktv";
+    package = lib.mkPackageOption pkgs "isponsorblocktv" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+      (pkgs.writeShellScriptBin "isponsorblocktv-setup" isponsorblocktv-setup)
+    ];
+
+    users.users.isponsorblocktv = {
+      isSystemUser = true;
+      group = "isponsorblocktv";
+      description = "iSponsorBlockTV service account";
+    };
+
+    users.groups.isponsorblocktv = { };
+
+    systemd.services.isponsorblocktv = {
+      description = "iSponsorBlockTV - SponsorBlock client for YouTube TV";
+      documentation = [ "https://github.com/dmunozv04/iSponsorBlockTV" ];
+
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      unitConfig.ConditionPathExists = "/var/lib/isponsorblocktv/config.json";
+
+      serviceConfig = {
+        ExecStart = "${isponsorblocktv-pkg} --data /var/lib/isponsorblocktv";
+        WorkingDirectory = "/var/lib/isponsorblocktv";
+
+        User = "isponsorblocktv";
+        Group = "isponsorblocktv";
+
+        StateDirectory = "isponsorblocktv"; # /var/lib/isponsorblocktv
+        StateDirectoryMode = "0700";
+        RuntimeDirectoryMode = "0700";
+
+        Restart = "always";
+        RestartSec = "10s";
+        StartLimitBurst = 5;
+        StartLimitIntervalSec = "120s";
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ReadWritePaths = [ "/var/lib/isponsorblocktv" ];
+
+        NoNewPrivileges = true;
+        CapabilityBoundingSet = "";
+        AmbientCapabilities = "";
+
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@raw-io"
+          "~@reboot"
+          "~@swap"
+          "~@obsolete"
+        ];
+        SystemCallArchitectures = "native";
+
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        UMask = "0066";
+
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ gaelj ];
+}
