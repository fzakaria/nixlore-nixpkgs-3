From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pykms: apply service hardening
Date: Mon, 28 Dec 2026 22:50:32 +0000
Message-ID: <608699.patch.63adf6a825de@nixpkgs.nixlore.dev>
In-Reply-To: <608699@nixpkgs.nixlore.dev>
References: <608699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608699/commits/63adf6a825de6673454bc4c899a75b329c4b1770
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pykms.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
index a8f08e5ab186..117c60091ec7 100644
--- a/nixos/modules/services/misc/pykms.nix
+++ b/nixos/modules/services/misc/pykms.nix
@@ -103,6 +103,30 @@ in
         SyslogIdentifier = "pykms";
         Restart = "on-failure";
         MemoryMax = cfg.memoryLimit;
+        PrivateDevices = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6";
+        ProtectSystem = "full";
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        ProcSubset = "pid";
+        ProtectProc = "invisible";
+        PrivateBPF = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+        RemoveIPC = true;
+        SystemCallFilter = [ "@system-service" ];
+        SystemCallArchitectures = "native";
+        UMask = "0007";
+        CapabilityBoundingSet = [ "" ];
       };
     };
   };
