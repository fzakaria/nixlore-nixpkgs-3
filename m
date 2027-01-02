From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/youtrack: apply service hardening
Date: Sat, 02 Jan 2027 13:20:11 +0000
Message-ID: <610551.patch.276cb550efa1@nixpkgs.nixlore.dev>
In-Reply-To: <610551@nixpkgs.nixlore.dev>
References: <610551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610551/commits/276cb550efa133a5aaa51df520ba6c121c92628a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/youtrack.nix | 27 ++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
index ca5fa2a8867e..26224269f771 100644
--- a/nixos/modules/services/web-apps/youtrack.nix
+++ b/nixos/modules/services/web-apps/youtrack.nix
@@ -173,6 +173,33 @@ in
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
+            ProtectSystem = "full";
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
