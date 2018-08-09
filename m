From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-node-exporter: add comment pointing to upstream bug
Date: Thu, 09 Aug 2018 16:49:56 +0000
Message-ID: <44824.patch.c2839a8e1f83@nixpkgs.nixlore.dev>
In-Reply-To: <44824@nixpkgs.nixlore.dev>
References: <44824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44824/commits/c2839a8e1f838eafb03954aeb133968d4bddb982
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/node-exporter.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
index 7b34eb17d965..bb86e59e4c33 100644
--- a/pkgs/servers/monitoring/prometheus/node-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/node-exporter.nix
@@ -1,5 +1,7 @@
 { stdenv, buildGo19Package, fetchFromGitHub }:
 
+# Go 1.10 causes segfaults:
+# https://github.com/prometheus/node_exporter/issues/870
 buildGo19Package rec {
   name = "node_exporter-${version}";
   version = "0.16.0";
