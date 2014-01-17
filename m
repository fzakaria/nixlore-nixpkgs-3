From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] couchdb(nixos): removing whitespace and line that was commented
Date: Fri, 17 Jan 2014 00:42:54 +0000
Message-ID: <1534.patch.c506a5ed5752@nixpkgs.nixlore.dev>
In-Reply-To: <1534@nixpkgs.nixlore.dev>
References: <1534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1534/commits/c506a5ed5752f410f5dde733e36e9722609237bd
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/couchdb.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
index 4dc2429786d6..926cb02c5e5b 100644
--- a/nixos/modules/services/databases/couchdb.nix
+++ b/nixos/modules/services/databases/couchdb.nix
@@ -10,7 +10,7 @@ let
       [couchdb]
       database_dir = ${cfg.databaseDir}
       uri_file = ${cfg.uriFile}
-      view_index_dir = ${cfg. viewIndexDir}
+      view_index_dir = ${cfg.viewIndexDir}
 
       [httpd]
       port = ${toString cfg.port}
@@ -197,7 +197,6 @@ in
         Group = cfg.group;
         Type = "forking";
         ExecStart = "${cfg.package}/bin/couchdb -b -o /dev/null -e /dev/null -p ${cfg.pidFile} -a ${configFile} -a ${configExtraFile} -a ${cfg.customConfigFile}";
-        #ExecStart = "${cfg.package}/bin/couchdb -b -o /dev/null -e /dev/null -p ${cfg.pidFile} -a ${configFile} -a ${configExtraFile} -a ${cfg.customConfigFile}";
         ExecStop = "${cfg.package}/bin/couchdb -d";
       };
     };
