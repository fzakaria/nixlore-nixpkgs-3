From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-zfs-exporter: 2.4.2 -> 3.1.0
Date: Sat, 02 Jan 2027 07:59:59 +0000
Message-ID: <610480.patch.ecd918bc229b@nixpkgs.nixlore.dev>
In-Reply-To: <610480@nixpkgs.nixlore.dev>
References: <610480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610480/commits/ecd918bc229b11f60c26bf86b3d1bb4e817ff323
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLogs:
* https://github.com/pdf/zfs_exporter/releases/tag/v3.0.0
* https://github.com/pdf/zfs_exporter/releases/tag/v3.1.0
---
 nixos/tests/prometheus-exporters.nix                | 2 ++
 pkgs/by-name/pr/prometheus-zfs-exporter/package.nix | 9 ++++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index a69d5b850a13..2128394456cd 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -2281,10 +2281,12 @@ let
         metricProvider = {
           boot.supportedFilesystems = [ "zfs" ];
           networking.hostId = "7327ded7";
+          virtualisation.emptyDiskImages = [ 4096 ];
         };
         exporterTest = ''
           wait_for_unit("prometheus-zfs-exporter.service")
           wait_for_unit("zfs.target")
+          succeed("zpool create morpheus /dev/vdb")
           wait_for_open_port(9134)
           wait_until_succeeds("curl -f localhost:9134/metrics | grep 'zfs_scrape_collector_success{.*} 1'")
         '';
diff --git a/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix b/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
index 82d8de94f02c..e08ae2707697 100644
--- a/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "zfs_exporter";
-  version = "2.4.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "pdf";
     repo = "zfs_exporter";
     rev = "v" + version;
-    hash = "sha256-KG812Ta5FOsroMM4jHAnttHFY+7ifYCyTUWXKsaoMhY=";
+    hash = "sha256-x/QF5HsrouQvcrj+heaO5j75VxLo6XXp1ek2GtfSnBc=";
   };
 
   vendorHash = "sha256-yt1JdxycBuKU0JBpKW3lzjnkfXmEguunIZx+LjwBX58=";
@@ -36,6 +36,9 @@ buildGoModule rec {
     mainProgram = "zfs_exporter";
     homepage = "https://github.com/pdf/zfs_exporter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      ma27
+    ];
   };
 }
