From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus-exporters-dnssec: respect port in listenAddr, remove redundant extraFlags override
Date: Thu, 31 Dec 2026 10:16:49 +0000
Message-ID: <609770.patch.0bf1ea28503c@nixpkgs.nixlore.dev>
In-Reply-To: <609770@nixpkgs.nixlore.dev>
References: <609770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609770/commits/0bf1ea28503ca1e773e61491a471fa5e58ee4414
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231101649.SNQhOQUfHcBnxOq8cWSMTxz3gMVg9XLAT29UxZRfQLw@z>

---
 .../prometheus/exporters/dnssec.nix           | 23 ++++---------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
index d06e58c2b04d..fe5e1e717c68 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
@@ -41,22 +41,16 @@ in
       '';
     };
 
-    listenAddress = lib.mkOption {
-      type = lib.types.nullOr lib.types.str;
-      default = null;
-      description = ''
-        Listen address as host IP and port definition.
-      '';
-      example = ":9204";
-    };
-
     resolvers = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
       description = ''
         DNSSEC capable resolver to be used for the check.
       '';
-      example = [ "0.0.0.0:53" ];
+      example = [
+        "0.0.0.0:53"
+        "8.8.8.8"
+      ];
     };
 
     timeout = lib.mkOption {
@@ -68,13 +62,6 @@ in
       example = "10s";
     };
 
-    extraFlags = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      description = ''
-        Extra commandline options when launching Prometheus.
-      '';
-    };
   };
 
   serviceOpts = {
@@ -86,7 +73,7 @@ in
             [ "${lib.getExe cfg.package}" ]
             ++ lib.optionals (cfg.configuration != null) [ "-config ${configFile}" ]
             ++ lib.optionals (cfg.listenAddress != null) [
-              "-listen-address ${lib.escapeShellArg cfg.listenAddress}"
+              "-listen-address ${lib.escapeShellArg cfg.listenAddress}:${toString cfg.port}"
             ]
             ++ lib.optionals (cfg.resolvers != [ ]) [
               "-resolvers ${lib.escapeShellArg (lib.concatStringsSep "," cfg.resolvers)}"
