From: "Andrew Martin" <andrew.thaddeus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make graphite do fewer recursive chowns when starting
Date: Wed, 29 Mar 2017 13:28:54 +0000
Message-ID: <24442.patch.dac6a554a333@nixpkgs.nixlore.dev>
In-Reply-To: <24442@nixpkgs.nixlore.dev>
References: <24442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24442/commits/dac6a554a33311ffc8fc31f2ffad4986e9faf8ac
X-GitHub-Login: andrewthad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index c5352e5887da..7ff10397b9a8 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -400,7 +400,8 @@ in {
 
           mkdir -p ${cfg.dataDir}/whisper
           chmod 0700 ${cfg.dataDir}/whisper
-          chown -R graphite:graphite ${cfg.dataDir}
+          chown graphite:graphite ${cfg.dataDir}
+          chown graphite:graphite ${cfg.dataDir}/whisper
         '';
       };
     })
@@ -489,7 +490,10 @@ in {
 
             touch ${dataDir}/db-created
 
-            chown -R graphite:graphite ${cfg.dataDir}
+            chown graphite:graphite ${cfg.dataDir}
+            chown graphite:graphite ${cfg.dataDir}/db-created
+            chown graphite:graphite ${cfg.dataDir}/whisper
+            chown -R graphite:graphite ${cfg.dataDir}/log
           fi
         '';
       };
@@ -528,7 +532,9 @@ in {
 
             touch ${dataDir}/db-created
 
-            chown -R graphite:graphite ${cfg.dataDir}
+            chown graphite:graphite ${cfg.dataDir}
+            chown graphite:graphite ${cfg.dataDir}/db-created
+            chown -R graphite:graphite ${cfg.dataDir}/cache
           fi
         '';
       };
@@ -549,7 +555,7 @@ in {
         preStart = ''
           if ! test -e ${dataDir}/db-created; then
             mkdir -p ${dataDir}
-            chown -R graphite:graphite ${dataDir}
+            chown graphite:graphite ${dataDir}
           fi
         '';
       };
