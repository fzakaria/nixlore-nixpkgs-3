From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] prometheus-node-exporter service: delete dead code
Date: Thu, 09 Nov 2017 09:30:53 +0000
Message-ID: <31427.patch.9be9f8919a38@nixpkgs.nixlore.dev>
In-Reply-To: <31427@nixpkgs.nixlore.dev>
References: <31427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31427/commits/9be9f8919a3845c75048d0c1492148dbc3b27e35
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a26b6c42908d2328aedf61ade188d1d363b95a24)
---
 nixos/modules/services/monitoring/prometheus/node-exporter.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/node-exporter.nix b/nixos/modules/services/monitoring/prometheus/node-exporter.nix
index 5a7e35d22b3a..d783d0aff4dd 100644
--- a/nixos/modules/services/monitoring/prometheus/node-exporter.nix
+++ b/nixos/modules/services/monitoring/prometheus/node-exporter.nix
@@ -4,9 +4,6 @@ with lib;
 
 let
   cfg = config.services.prometheus.nodeExporter;
-  cmdlineArgs = cfg.extraFlags ++ [
-    "-web.listen-address=${cfg.listenAddress}"
-  ];
 in {
   options = {
     services.prometheus.nodeExporter = {
