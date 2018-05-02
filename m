From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nginx-exporter: fix bool to string coercion
Date: Wed, 02 May 2018 14:06:04 +0000
Message-ID: <39856.patch.2265e8078103@nixpkgs.nixlore.dev>
In-Reply-To: <39856@nixpkgs.nixlore.dev>
References: <39856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39856/commits/2265e80781032479fa5691d9ab28107cd7ce9c39
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/prometheus/exporters/nginx.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
index 39054c2b73dd..431dd8b4ead7 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
@@ -39,7 +39,7 @@ in
           --nginx.scrape_uri '${cfg.scrapeUri}' \
           --telemetry.address ${cfg.listenAddress}:${toString cfg.port} \
           --telemetry.endpoint ${cfg.telemetryEndpoint} \
-          --insecure ${cfg.insecure} \
+          --insecure ${toString cfg.insecure} \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
     };
