From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] neo4j module: backward compat
Date: Fri, 07 Oct 2016 08:54:25 +0000
Message-ID: <19319.patch.49acfd31b0c2@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/49acfd31b0c282c70bcfa816ce32909b8f1b308a
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index 7cffb8a96815..f33952d943b5 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -11,6 +11,8 @@ let
     dbms.directories.data=${cfg.dataDir}/data
     dbms.directories.metrics=${cfg.dataDir}/metrics
     dbms.directories.plugins=${cfg.dataDir}/plugins
+    dbms.allow_format_migration=true
+    dbms.security.auth_enabled=false
     dbms.connector.http.type=HTTP
     dbms.connector.http.enabled=true
     dbms.connector.http.address=${cfg.listenAddress}:${toString cfg.port}
