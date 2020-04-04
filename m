From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/elk: Still test free ELK stack when enableUnfree is passed
Date: Sat, 04 Apr 2020 11:59:11 +0000
Message-ID: <84250.patch.fde17c4122a5@nixpkgs.nixlore.dev>
In-Reply-To: <84250@nixpkgs.nixlore.dev>
References: <84250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84250/commits/fde17c4122a5250f0ebbd1786094afe12f6d8ac4
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My gut feeling is that enableUnfree should strictly increase the test coverage
-- not disable the testing of the OSS version.
---
 nixos/tests/elk.nix | 43 +++++++++++++++++++++----------------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index d3dc6dde1359..645a644c8732 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -2,8 +2,8 @@
   config ? {},
   pkgs ? import ../.. { inherit system config; },
   enableUnfree ? false
-  # To run the test on the unfree ELK use the folllowing command:
-  # NIXPKGS_ALLOW_UNFREE=1 nix-build nixos/tests/elk.nix -A ELK-6 --arg enableUnfree true
+  # To additionally run the test on the unfree ELK use the folllowing command:
+  # NIXPKGS_ALLOW_UNFREE=1 nix-build nixos/tests/elk.nix --arg enableUnfree true
 }:
 
 let
@@ -180,33 +180,32 @@ let
           )
     '';
   }) {};
-in pkgs.lib.mapAttrs mkElkTest {
-  ELK-6 =
-    if enableUnfree
-    then {
+in pkgs.lib.mapAttrs mkElkTest ({
+  ELK-6 = {
+    elasticsearch = pkgs.elasticsearch6-oss;
+    logstash      = pkgs.logstash6-oss;
+    kibana        = pkgs.kibana6-oss;
+    journalbeat   = pkgs.journalbeat6;
+  };
+  ELK-7 = {
+    elasticsearch = pkgs.elasticsearch7-oss;
+    logstash      = pkgs.logstash7-oss;
+    kibana        = pkgs.kibana7-oss;
+    journalbeat   = pkgs.journalbeat7;
+  };
+} // (if enableUnfree
+  then {
+    ELK-6-UNFREE = {
       elasticsearch = pkgs.elasticsearch6;
       logstash      = pkgs.logstash6;
       kibana        = pkgs.kibana6;
       journalbeat   = pkgs.journalbeat6;
-    }
-    else {
-      elasticsearch = pkgs.elasticsearch6-oss;
-      logstash      = pkgs.logstash6-oss;
-      kibana        = pkgs.kibana6-oss;
-      journalbeat   = pkgs.journalbeat6;
     };
-  ELK-7 =
-    if enableUnfree
-    then {
+    ELK-7-UNFREE = {
       elasticsearch = pkgs.elasticsearch7;
       logstash      = pkgs.logstash7;
       kibana        = pkgs.kibana7;
       journalbeat   = pkgs.journalbeat7;
-    }
-    else {
-      elasticsearch = pkgs.elasticsearch7-oss;
-      logstash      = pkgs.logstash7-oss;
-      kibana        = pkgs.kibana7-oss;
-      journalbeat   = pkgs.journalbeat7;
     };
-}
+  }
+  else {}))
