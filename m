From: =?utf-8?q?Stanislav_Luke=C5=A1?= <exyi@outlook.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus/exportes/collectd: fixed authFile option
Date: Wed, 18 Dec 2019 17:31:04 +0000
Message-ID: <75884.patch.89ea0dd7c4af@nixpkgs.nixlore.dev>
In-Reply-To: <75884@nixpkgs.nixlore.dev>
References: <75884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75884/commits/89ea0dd7c4afa8ba61d3cb7fdbeb444fbe9c2af6
X-GitHub-Login: exyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was present before, but it was apparently ignored
---
 .../services/monitoring/prometheus/exporters/collectd.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
index f67596f05a3a..30c6cf0ecd7b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
@@ -61,6 +61,7 @@ in
     collectSettingsArgs = optionalString (cfg.collectdBinary.enable) ''
       --collectd.listen-address ${cfg.collectdBinary.listenAddress}:${toString cfg.collectdBinary.port} \
       --collectd.security-level ${cfg.collectdBinary.securityLevel} \
+      ${optionalString (cfg.collectdBinary.authFile != null) "-collectd.auth-file ${escapeShellArg cfg.collectdBinary.authFile}"} \
     '';
   in {
     serviceConfig = {
