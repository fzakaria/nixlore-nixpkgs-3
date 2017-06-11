From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-daemon: Add CPU and IO weight options, defaulting to very low
Date: Sun, 11 Jun 2017 19:08:20 +0000
Message-ID: <26520.patch.9975d17f8d4a@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520/commits/9975d17f8d4ae144c45ef149223300097904aa77
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index bf1304ee7ac2..ae9f59f1eb76 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -174,6 +174,25 @@ in
         '';
       };
 
+      daemonCPUWeight = mkOption {
+        type = types.int;
+        default = 20;
+        description = ''
+          Nix daemon service CPU weight. This sets the overall priority of its
+          CPU use, but does not limit maximum use. The system-wide default is 100.
+        '';
+      };
+
+      daemonIOWeight = mkOption {
+        type = types.int;
+        default = 20;
+        description = ''
+          Nix daemon service I/O weight. This sets the overall priority of its
+          disk I/O use, but does not limit maximum use. The system-wide default
+          is 100.
+        '';
+      };
+
       buildMachines = mkOption {
         type = types.listOf types.attrs;
         default = [];
@@ -346,7 +365,7 @@ in
 
 
   ###### implementation
-
+  
   config = {
 
     nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
@@ -387,6 +406,8 @@ in
 
         serviceConfig =
           { Nice = cfg.daemonNiceLevel;
+            CPUWeight = assert (cfg.daemonCPUWeight >= 1 && cfg.daemonCPUWeight <= 10000); cfg.daemonCPUWeight;
+            IOWeight = assert (cfg.daemonIOWeight >= 1 && cfg.daemonIOWeight <= 10000); cfg.daemonIOWeight;
             IOSchedulingPriority = cfg.daemonIONiceLevel;
             LimitNOFILE = 4096;
           };
