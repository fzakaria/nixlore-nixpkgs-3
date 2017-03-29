From: "Andrew Martin" <andrew.thaddeus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] do not make graphite owner of db-created, also create it at last step of database setup
Date: Wed, 29 Mar 2017 13:28:55 +0000
Message-ID: <24442.patch.8451edbe8601@nixpkgs.nixlore.dev>
In-Reply-To: <24442@nixpkgs.nixlore.dev>
References: <24442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24442/commits/8451edbe8601a013b8ceffabc51cb7612ac99e8a
X-GitHub-Login: andrewthad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index 7ff10397b9a8..cb47310ef8b6 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -488,12 +488,11 @@ in {
             # create index
             ${pkgs.python27Packages.graphite_web}/bin/build-index.sh
 
-            touch ${dataDir}/db-created
-
             chown graphite:graphite ${cfg.dataDir}
-            chown graphite:graphite ${cfg.dataDir}/db-created
             chown graphite:graphite ${cfg.dataDir}/whisper
             chown -R graphite:graphite ${cfg.dataDir}/log
+
+            touch ${dataDir}/db-created
           fi
         '';
       };
@@ -530,11 +529,10 @@ in {
             mkdir -p ${dataDir}/cache/
             chmod 0700 ${dataDir}/cache/
 
-            touch ${dataDir}/db-created
-
             chown graphite:graphite ${cfg.dataDir}
-            chown graphite:graphite ${cfg.dataDir}/db-created
             chown -R graphite:graphite ${cfg.dataDir}/cache
+
+            touch ${dataDir}/db-created
           fi
         '';
       };
