From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Prometheus2: --web.external-url need two dash.
Date: Mon, 25 Mar 2019 13:46:10 +0000
Message-ID: <58255.patch.5ae25922b57f@nixpkgs.nixlore.dev>
In-Reply-To: <58255@nixpkgs.nixlore.dev>
References: <58255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58255/commits/5ae25922b57fb3300a9a3520655122022fe7991e
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index c2dcf1f30366..4a0e890ee977 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -91,7 +91,7 @@ let
     "--web.listen-address=${cfg2.listenAddress}"
     "--alertmanager.notification-queue-capacity=${toString cfg2.alertmanagerNotificationQueueCapacity}"
     "--alertmanager.timeout=${toString cfg2.alertmanagerTimeout}s"
-    (optionalString (cfg2.webExternalUrl != null) "-web.external-url=${cfg2.webExternalUrl}")
+    (optionalString (cfg2.webExternalUrl != null) "--web.external-url=${cfg2.webExternalUrl}")
   ];
 
   promTypes.globalConfig = types.submodule {
