From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] prometheus-node-exporter: use mf fork with zfs fix
Date: Thu, 09 Nov 2017 09:30:36 +0000
Message-ID: <31427.patch.50d5656035cb@nixpkgs.nixlore.dev>
In-Reply-To: <31427@nixpkgs.nixlore.dev>
References: <31427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31427/commits/50d5656035cbf8c0fe983357b8db813b1a175ca3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/prometheus/node_exporter/pull/714.
---
 pkgs/servers/monitoring/prometheus/node-exporter.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
index 046283d903fd..8bcc1ad3e652 100644
--- a/pkgs/servers/monitoring/prometheus/node-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/node-exporter.nix
@@ -2,16 +2,16 @@
 
 buildGoPackage rec {
   name = "node_exporter-${version}";
-  version = "0.15.0";
-  rev = "v${version}";
+  version = "0.15.0+zfs-fix";
+  rev = "fix/zfs-uint64-stats";
 
   goPackagePath = "github.com/prometheus/node_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
-    owner = "prometheus";
+    owner = "mayflower";
     repo = "node_exporter";
-    sha256 = "0v1m6m9fmlw66s9v50y2rfr5kbpb9mxbwpcab4cmgcjs1y7wcn49";
+    sha256 = "00gwr3zlbzj2gbpz59b1748p7xkzpv0rrc5afv2gqncc9pl2xgbl";
   };
 
   preFixup = stdenv.lib.optionalString stdenv.isDarwin ''
