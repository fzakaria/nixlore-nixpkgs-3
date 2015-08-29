From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] prometheus-pushgateway: move go-bindata into nativeBuildInputs
Date: Sat, 29 Aug 2015 21:51:57 +0000
Message-ID: <9539.patch.e734ce05b869@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539/commits/e734ce05b86974738c5e6c504b5cbf618bf709f2
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thereotically make life easier for a future cross-compilation path.
---
 .../prometheus/pushgateway/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/pushgateway/default.nix b/pkgs/servers/monitoring/prometheus/pushgateway/default.nix
index 1b0fcd7485e2..5d21b53ab722 100644
--- a/pkgs/servers/monitoring/prometheus/pushgateway/default.nix
+++ b/pkgs/servers/monitoring/prometheus/pushgateway/default.nix
@@ -15,21 +15,24 @@ let self = buildGoPackage rec {
   };
 
   buildInputs = [
-    go-bindata.bin
     protobuf
     httprouter
     golang_protobuf_extensions
     prometheus.client_golang
   ];
 
+  nativeBuildInputs = [
+    go-bindata.bin
+  ];
+
   buildFlagsArray = ''
     -ldflags=
-        -X main.buildVersion ${rev}
-        -X main.buildRev ${rev}
-        -X main.buildBranch master
-        -X main.buildUser nix@nixpkgs
-        -X main.buildDate 20150101-00:00:00
-        -X main.goVersion ${lib.getVersion go}
+        -X main.buildVersion=${rev}
+        -X main.buildRev=${rev}
+        -X main.buildBranch=master
+        -X main.buildUser=nix@nixpkgs
+        -X main.buildDate=20150101-00:00:00
+        -X main.goVersion=${lib.getVersion go}
   '';
 
   preBuild = ''
