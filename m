From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/tests/elk.nix: make sure the test doesn't wait for too long on elasticsearch-curator
Date: Thu, 02 Aug 2018 08:28:48 +0000
Message-ID: <44340.patch.241377ee76b0@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340/commits/241377ee76b0f3c8f9a852756689ec01fe05764a
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/elk.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index 665e27a05534..15be72b80bba 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -72,7 +72,7 @@ let
                   1:
                     action: delete_indices
                     description: >-
-                      Delete indices older than 1 minute (based on index name), for logstash-
+                      Delete indices older than 1 second (based on index name), for logstash-
                       prefixed indices. Ignore the error if the filter does not result in an
                       actionable list of indices (ignore_empty_list) and exit cleanly.
                     options:
@@ -86,7 +86,7 @@ let
                       source: name
                       direction: older
                       timestring: '%Y.%m.%d'
-                      unit: minutes
+                      unit: seconds
                       unit_count: 1
                 '';
               };
@@ -118,6 +118,8 @@ let
       # See if logstash messages arive in elasticsearch.
       $one->waitUntilSucceeds("curl --silent --show-error '${esUrl}/_search' -H 'Content-Type: application/json' -d '{\"query\" : { \"match\" : { \"message\" : \"flowers\"}}}' | jq .hits.total | grep -v 0");
       $one->waitUntilSucceeds("curl --silent --show-error '${esUrl}/_search' -H 'Content-Type: application/json' -d '{\"query\" : { \"match\" : { \"message\" : \"dragons\"}}}' | jq .hits.total | grep 0");
+
+      # Test elasticsearch-curator.
       $one->systemctl("stop logstash");
       $one->systemctl("start elasticsearch-curator");
       $one->waitUntilSucceeds("! curl --silent --show-error '${esUrl}/_cat/indices' | grep logstash | grep -q ^$1");
