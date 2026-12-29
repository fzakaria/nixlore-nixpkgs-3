From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters-speedtest: add package option
Date: Tue, 29 Dec 2026 16:13:09 +0000
Message-ID: <608990.patch.4ce84a4459a2@nixpkgs.nixlore.dev>
In-Reply-To: <608990@nixpkgs.nixlore.dev>
References: <608990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608990/commits/4ce84a4459a290be7df7172a654e126e5b6f490b
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/speedtest.nix   | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix b/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
index 143cda300096..23bf2cc6cf06 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
@@ -12,12 +12,15 @@ let
     types
     concatStringsSep
     optionalString
+    mkPackageOption
+    getExe
     ;
 in
 {
   port = 9798;
 
   extraOpts = {
+    package = mkPackageOption pkgs "prometheus-speedtest-exporter" { };
     serverID = mkOption {
       type = types.int;
       default = -1;
@@ -39,7 +42,7 @@ in
   serviceOpts = {
     serviceConfig = {
       ExecStart = ''
-        ${pkgs.prometheus-speedtest-exporter}/bin/speedtest_exporter \
+        ${getExe cfg.package} \
           -listen-address ${cfg.listenAddress} \
           -port ${toString cfg.port} \
           -server_id ${toString cfg.serverID} \
