From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/graylog: test graylog-7_2 with opensearch
Date: Sat, 26 Dec 2026 09:08:55 +0000
Message-ID: <607558.patch.a9dc51fc558a@nixpkgs.nixlore.dev>
In-Reply-To: <607558@nixpkgs.nixlore.dev>
References: <607558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607558/commits/a9dc51fc558a4d0ddd54f65fd157f40b82518c87
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 nixos/tests/graylog.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/graylog.nix b/nixos/tests/graylog.nix
index 32c419378713..e9232dbe0d52 100644
--- a/nixos/tests/graylog.nix
+++ b/nixos/tests/graylog.nix
@@ -1,7 +1,7 @@
 { pkgs, lib, ... }:
 {
   name = "graylog";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ bbenno ];
 
   nodes.machine =
     { pkgs, ... }:
@@ -10,14 +10,11 @@
       virtualisation.diskSize = 1024 * 6;
 
       services.mongodb.enable = true;
-      services.elasticsearch.enable = true;
-      services.elasticsearch.extraConf = ''
-        network.publish_host: 127.0.0.1
-        network.bind_host: 127.0.0.1
-      '';
+      services.opensearch.enable = true;
 
       services.graylog = {
         enable = true;
+        package = pkgs.graylog-7_2;
         passwordSecret = "YGhZ59wXMrYOojx5xdgEpBpDw2N6FbhM4lTtaJ1KPxxmKrUvSlDbtWArwAWMQ5LKx1ojHEVrQrBMVRdXbRyZLqffoUzHfssc";
         elasticsearchHosts = [ "http://localhost:9200" ];
 
