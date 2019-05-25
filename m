From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cadvisor: expose interval options
Date: Sat, 25 May 2019 22:26:08 +0000
Message-ID: <62071.patch.a0aa010068b9@nixpkgs.nixlore.dev>
In-Reply-To: <62071@nixpkgs.nixlore.dev>
References: <62071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62071/commits/a0aa010068b9ed6e3c021391007f50838417a450
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/cadvisor.nix  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
index 6ca420a05b23..859f103fe7b9 100644
--- a/nixos/modules/services/monitoring/cadvisor.nix
+++ b/nixos/modules/services/monitoring/cadvisor.nix
@@ -84,6 +84,39 @@ in {
         type = types.bool;
         description = "Cadvisor storage driver, enable secure communication.";
       };
+
+      globalHousekeepingInterval = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Interval between global housekeepings.
+
+          The value is parsed with <link xlink:href='https://golang.org/pkg/time/#ParseDuration'>time.ParseDuration</link>.
+        '';
+        example = "1m0s";
+      };
+
+      housekeepingInterval = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Interval between container housekeepings.
+
+          The value is parsed with <link xlink:href='https://golang.org/pkg/time/#ParseDuration'>time.ParseDuration</link>.
+        '';
+        example = "1s";
+      };
+
+      maxHousekeepingInterval = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Largest interval to allow between container housekeepings.
+
+          The value is parsed with <link xlink:href='https://golang.org/pkg/time/#ParseDuration'>time.ParseDuration</link>.
+        '';
+        example = "1m0s";
+      };
     };
   };
 
@@ -112,6 +145,12 @@ in {
             -logtostderr=true \
             -listen_ip="${cfg.listenAddress}" \
             -port="${toString cfg.port}" \
+            ${optionalString (cfg.globalHousekeepingInterval != null)
+              "--global_housekeeping_interval=${cfg.globalHousekeepingInterval}"} \
+            ${optionalString (cfg.housekeepingInterval != null)
+              "--housekeeping_interval=${cfg.housekeepingInterval}"} \
+            ${optionalString (cfg.maxHousekeepingInterval != null)
+              "--max_housekeeping_interval=${cfg.maxHousekeepingInterval}"} \
             ${optionalString (cfg.storageDriver != null) ''
               -storage_driver "${cfg.storageDriver}" \
               -storage_driver_user "${cfg.storageDriverHost}" \
