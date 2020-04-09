From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/k3s: add config assertions and trim unneeded bits
Date: Thu, 09 Apr 2020 07:55:30 +0000
Message-ID: <84783.patch.98a50a128602@nixpkgs.nixlore.dev>
In-Reply-To: <84783@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783/commits/98a50a128602da0061501379dde58e11a68b8ff8
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 2b0432059f54..6c7d27bf8c96 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -60,6 +60,17 @@ in
   # implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.role != "agent" -> cfg.serverAdr == "";
+        message = "serverAddr should only be set if role is 'agent'";
+      }
+      {
+        assertion = cfg.role != "agent" -> cfg.token == "";
+        message = "token should only be set if role is 'agent'";
+      }
+    ];
+
     virtualisation.docker = mkIf cfg.docker {
       enable = mkDefault true;
     };
@@ -78,10 +89,6 @@ in
         Type = "notify";
         KillMode = "process";
         Delegate = "yes";
-        LimitNOFILE = "infinity";
-        LimitNPROC = "infinity";
-        LimitCORE = "infinity";
-        TasksMax = "infinity";
         Restart = "always";
         RestartSec = "5s";
         ExecStart = concatStringsSep " \\\n " (
@@ -94,7 +101,5 @@ in
         );
       };
     };
-
-    environment.systemPackages = [ cfg.package ];
   };
 }
