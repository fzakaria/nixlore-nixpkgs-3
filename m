From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/prometheus-exporters-dnssec: add package option
Date: Thu, 31 Dec 2026 10:16:48 +0000
Message-ID: <609770.patch.89b818300060@nixpkgs.nixlore.dev>
In-Reply-To: <609770@nixpkgs.nixlore.dev>
References: <609770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609770/commits/89b818300060220e6b8de0c06b3fcf6368a2a48b
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231101648.ch2o-N_ggPhaXQS90jTAZBMD9BDyZNsUajLPVeGt0Dc@z>

---
 .../services/monitoring/prometheus/exporters/dnssec.nix       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
index 067d7dacfa27..d06e58c2b04d 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
@@ -12,6 +12,8 @@ in
 {
   port = 9204;
   extraOpts = {
+    package = lib.mkPackageOption pkgs "prometheus-dnssec-exporter" { };
+
     configuration = lib.mkOption {
       type = lib.types.nullOr lib.types.attrs;
       default = null;
@@ -81,7 +83,7 @@ in
         startScript = pkgs.writeShellScriptBin "prometheus-dnssec-exporter-start" "${lib.concatStringsSep
           " "
           (
-            [ "${pkgs.prometheus-dnssec-exporter}/bin/prometheus-dnssec-exporter" ]
+            [ "${lib.getExe cfg.package}" ]
             ++ lib.optionals (cfg.configuration != null) [ "-config ${configFile}" ]
             ++ lib.optionals (cfg.listenAddress != null) [
               "-listen-address ${lib.escapeShellArg cfg.listenAddress}"
