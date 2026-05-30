From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] beats: 7.17.27 -> 8.19.25
Date: Sat, 30 May 2026 12:43:28 +0000
Message-ID: <525946.patch.175c641fc71d@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/175c641fc71d06db48f312c7496b483f8b94af90
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 nixos/modules/services/logging/filebeat.nix   |  4 +-
 nixos/modules/services/logging/heartbeat.nix  |  2 +-
 .../services/monitoring/metricbeat.nix        |  2 +-
 pkgs/misc/logging/beats/7.x.nix               | 77 -------------------
 pkgs/misc/logging/beats/8.x.nix               |  6 ++
 pkgs/top-level/all-packages.nix               | 22 ++----
 6 files changed, 15 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/misc/logging/beats/7.x.nix

diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
index 53a00be860d7..163b6c4d751a 100644
--- a/nixos/modules/services/logging/filebeat.nix
+++ b/nixos/modules/services/logging/filebeat.nix
@@ -29,7 +29,7 @@ in
       enable = mkEnableOption "filebeat";
 
       package = mkPackageOption pkgs "filebeat" {
-        example = "filebeat7";
+        example = "filebeat8";
       };
 
       inputs = mkOption {
@@ -72,7 +72,7 @@ in
         );
         example = literalExpression ''
           {
-            journald.id = "everything";  # Only for filebeat7
+            journald.id = "everything";
             log = {
               enabled = true;
               paths = [
diff --git a/nixos/modules/services/logging/heartbeat.nix b/nixos/modules/services/logging/heartbeat.nix
index 8cc99e84c9bf..3658ed2fa9d8 100644
--- a/nixos/modules/services/logging/heartbeat.nix
+++ b/nixos/modules/services/logging/heartbeat.nix
@@ -23,7 +23,7 @@ in
       enable = lib.mkEnableOption "heartbeat, uptime monitoring";
 
       package = lib.mkPackageOption pkgs "heartbeat" {
-        example = "heartbeat7";
+        example = "heartbeat8";
       };
 
       name = lib.mkOption {
diff --git a/nixos/modules/services/monitoring/metricbeat.nix b/nixos/modules/services/monitoring/metricbeat.nix
index b3ff2ce85910..5df00b17794f 100644
--- a/nixos/modules/services/monitoring/metricbeat.nix
+++ b/nixos/modules/services/monitoring/metricbeat.nix
@@ -27,7 +27,7 @@ in
       enable = mkEnableOption "metricbeat";
 
       package = mkPackageOption pkgs "metricbeat" {
-        example = "metricbeat7";
+        example = "metricbeat8";
       };
 
       modules = mkOption {
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
deleted file mode 100644
index 8f31122c6b35..000000000000
--- a/pkgs/misc/logging/beats/7.x.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  elk7Version,
-  buildGoModule,
-  libpcap,
-  systemdLibs,
-}:
-
-let
-  beat =
-    package: extraArgs:
-    buildGoModule (
-      finalAttrs:
-      {
-        pname = package;
-        version = elk7Version;
-
-        src = fetchFromGitHub {
-          owner = "elastic";
-          repo = "beats";
-          tag = "v${finalAttrs.version}";
-          hash = "sha256-TzcKB1hIHe1LNZ59GcvR527yvYqPKNXPIhpWH2vyMTY=";
-        };
-
-        vendorHash = "sha256-JOCcceYYutC5MI+/lXBqcqiET+mcrG1e3kWySo3+NIk=";
-
-        subPackages = [ package ];
-
-        meta = {
-          homepage = "https://www.elastic.co/products/beats";
-          license = lib.licenses.asl20;
-          maintainers = with lib.maintainers; [
-            basvandijk
-            dfithian
-          ];
-          platforms = lib.platforms.linux;
-        }
-        // (extraArgs.meta or { });
-      }
-      // removeAttrs extraArgs [
-        "meta"
-      ]
-    );
-in
-rec {
-  auditbeat7 = beat "auditbeat" {
-    meta.description = "Lightweight shipper for audit data";
-  };
-  filebeat7 = beat "filebeat" {
-    meta.description = "Lightweight shipper for logfiles";
-    buildInputs = [ systemdLibs ];
-    tags = [ "withjournald" ];
-    postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs) ]} "$out/bin/filebeat"
-    '';
-  };
-  heartbeat7 = beat "heartbeat" {
-    meta.description = "Lightweight shipper for uptime monitoring";
-  };
-  metricbeat7 = beat "metricbeat" {
-    meta.description = "Lightweight shipper for metrics";
-  };
-  packetbeat7 = beat "packetbeat" {
-    buildInputs = [ libpcap ];
-    meta.description = "Network packet analyzer that ships data to Elasticsearch";
-    meta.longDescription = ''
-      Packetbeat is an open source network packet analyzer that ships the
-      data to Elasticsearch.
-
-      Think of it like a distributed real-time Wireshark with a lot more
-      analytics features. The Packetbeat shippers sniff the traffic between
-      your application processes, parse on the fly protocols like HTTP, MySQL,
-      PostgreSQL, Redis or Thrift and correlate the messages into transactions.
-    '';
-  };
-}
diff --git a/pkgs/misc/logging/beats/8.x.nix b/pkgs/misc/logging/beats/8.x.nix
index 0fe3b43a6164..05d804d36acc 100644
--- a/pkgs/misc/logging/beats/8.x.nix
+++ b/pkgs/misc/logging/beats/8.x.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   libpcap,
+  nixosTests,
 }:
 
 let
@@ -58,6 +59,11 @@ in
   };
   metricbeat8 = beat "metricbeat" {
     meta.description = "Lightweight shipper for metrics";
+    passthru = {
+      tests = {
+        elk = nixosTests.elk.ELK-8;
+      };
+    };
   };
   packetbeat8 = beat "packetbeat" {
     buildInputs = [ libpcap ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ed07b656549..d2965918cb07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1332,14 +1332,6 @@ with pkgs;
 
   beautysh = with python3.pkgs; toPythonApplication beautysh;
 
-  inherit (callPackages ../misc/logging/beats/7.x.nix { })
-    auditbeat7
-    filebeat7
-    heartbeat7
-    metricbeat7
-    packetbeat7
-    ;
-
   inherit (callPackages ../misc/logging/beats/8.x.nix { })
     auditbeat8
     heartbeat8
@@ -1347,11 +1339,11 @@ with pkgs;
     packetbeat8
     ;
 
-  auditbeat = auditbeat7;
-  filebeat = filebeat7;
-  heartbeat = heartbeat7;
-  metricbeat = metricbeat7;
-  packetbeat = packetbeat7;
+  auditbeat = auditbeat8;
+  filebeat = filebeat8;
+  heartbeat = heartbeat8;
+  metricbeat = metricbeat8;
+  packetbeat = packetbeat8;
 
   biliass = with python3.pkgs; toPythonApplication biliass;
 
@@ -1823,10 +1815,6 @@ with pkgs;
     mkDerivation = buildEmscriptenPackage;
   };
 
-  # The latest version used by logstash and the beats from elastic.
-  # When updating make sure to update all plugins or they will break!
-  elk7Version = "7.17.27";
-
   elasticsearch = elasticsearch8;
 
   elasticsearchPlugins = recurseIntoAttrs (
