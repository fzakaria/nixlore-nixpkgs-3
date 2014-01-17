From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] folders of pidFile and uriFile should be writable by couchdb user/group
Date: Fri, 17 Jan 2014 00:42:55 +0000
Message-ID: <1534.patch.2ce0ba3c2c7b@nixpkgs.nixlore.dev>
In-Reply-To: <1534@nixpkgs.nixlore.dev>
References: <1534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1534/commits/2ce0ba3c2c7bfe575b15811473a33a4641681bdc
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/couchdb.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
index 926cb02c5e5b..334b0ac77297 100644
--- a/nixos/modules/services/databases/couchdb.nix
+++ b/nixos/modules/services/databases/couchdb.nix
@@ -167,7 +167,6 @@ in
         fi
         if ! test -e ${cfg.uriFile}; then
           mkdir -p `dirname ${cfg.uriFile}`;
-          touch ${cfg.uriFile};
         fi
         if ! test -e ${cfg.logFile}; then
           mkdir -p `dirname ${cfg.logFile}`;
@@ -183,8 +182,8 @@ in
         if ! test -e ${cfg.viewIndexDir}; then
           mkdir -p ${cfg.viewIndexDir};
         fi
-        chown ${cfg.user}:${cfg.group} ${cfg.pidFile}
-        chown ${cfg.user}:${cfg.group} ${cfg.uriFile}
+        chown ${cfg.user}:${cfg.group} `dirname ${cfg.pidFile}`
+        chown ${cfg.user}:${cfg.group} `dirname ${cfg.uriFile}`
         chown ${cfg.user}:${cfg.group} ${cfg.logFile}
         chown ${cfg.user}:${cfg.group} ${cfg.customConfigFile}
         chown ${cfg.user}:${cfg.group} ${cfg.databaseDir}
