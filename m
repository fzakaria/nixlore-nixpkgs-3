From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/graylog: test graylog-7_2 with opensearch
Date: Sat, 26 Dec 2026 09:08:55 +0000
Message-ID: <607558.patch.882cb8b774e3@nixpkgs.nixlore.dev>
In-Reply-To: <607558@nixpkgs.nixlore.dev>
References: <607558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607558/commits/882cb8b774e32477387e9e6c81c33d93365d0234
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 nixos/tests/graylog.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/graylog.nix b/nixos/tests/graylog.nix
index 32c419378713..0f3226801bf4 100644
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
 
@@ -127,7 +124,7 @@
 
       machine.succeed(
           'test "$(curl -X GET '
-          + "-sSfL 'http://127.0.0.1:9000/api/search/universal/relative?query=*' "
+          + "-sSfL 'http://127.0.0.1:9000/api/search/universal/relative?query=*&range=0' "
           + f"-u {session}:session "
           + "-H 'Accept: application/json' "
           + "-H 'Content-Type: application/json' "
