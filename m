From: "Tanner Doshier" <git@doshitan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus service: fix basic auth option
Date: Fri, 24 Feb 2017 19:38:05 +0000
Message-ID: <23155.patch.b846ce524325@nixpkgs.nixlore.dev>
In-Reply-To: <23155@nixpkgs.nixlore.dev>
References: <23155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23155/commits/b846ce524325f4cfea688b41661e5caea18a2dcf
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If some configuration is provided, we need to filter out the `_module` key or
else it breaks prometheus.
---
 nixos/modules/services/monitoring/prometheus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index a07445ce167c..cf9deccbffe2 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -134,6 +134,7 @@ let
           };
         });
         default = null;
+        apply = x: if x == null then null else _filter x;
         description = ''
           Optional http login credentials for metrics scraping.
         '';
