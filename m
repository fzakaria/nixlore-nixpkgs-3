From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/youtrack: apply service hardening
Date: Sat, 02 Jan 2027 13:20:11 +0000
Message-ID: <610551.patch.18200d9dbe85@nixpkgs.nixlore.dev>
In-Reply-To: <610551@nixpkgs.nixlore.dev>
References: <610551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610551/commits/18200d9dbe85cd9ed791a1bf28e409e408d5e5fc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/youtrack.nix | 28 ++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
index ca5fa2a8867e..3481d25ebf1a 100644
--- a/nixos/modules/services/web-apps/youtrack.nix
+++ b/nixos/modules/services/web-apps/youtrack.nix
@@ -173,6 +173,34 @@ in
             Group = "youtrack";
             Restart = "on-failure";
             ExecStart = "${package}/bin/youtrack run";
+            PrivateDevices = true;
+            RestrictAddressFamilies = [
+              "AF_INET"
+              "AF_INET6"
+              "AF_UNIX"
+            ];
+            ProtectProc = "noaccess";
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            NoNewPrivileges = true;
+            MemoryDenyWriteExecute = false; # jvm
+            PrivateBPF = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictNamespaces = true;
+            LockPersonality = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            PrivateMounts = true;
+            RemoveIPC = true;
+            SystemCallFilter = [ "@system-service" ];
+            SystemCallArchitectures = "native";
+            UMask = "0077";
+            CapabilityBoundingSet = [ "" ];
           }
           (lib.mkIf (cfg.statePath == "/var/lib/youtrack") {
             StateDirectory = "youtrack";
