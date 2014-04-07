From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: implement `systemd.services.dataPrefix`, add a few example modules using this
Date: Mon, 07 Apr 2014 21:11:06 +0000
Message-ID: <2165.patch.4681071a8dfe@nixpkgs.nixlore.dev>
In-Reply-To: <2165@nixpkgs.nixlore.dev>
References: <2165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2165/commits/4681071a8dfe6ab8b3b9ddac963ddc9a77903db7
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/lib.nix                      | 16 ++++++++++++++--
 nixos/modules/services/amqp/rabbitmq.nix        |  2 +-
 nixos/modules/services/databases/couchdb.nix    |  8 ++++----
 nixos/modules/services/databases/postgresql.nix |  2 +-
 nixos/modules/services/search/elasticsearch.nix |  2 +-
 5 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/misc/lib.nix b/nixos/modules/misc/lib.nix
index 18fc68a69883..382e34e23259 100644
--- a/nixos/modules/misc/lib.nix
+++ b/nixos/modules/misc/lib.nix
@@ -1,15 +1,27 @@
 { config, pkgs, ... }:
 
+with pkgs.lib;
+
 {
   options = {
-    lib = pkgs.lib.mkOption {
+    lib = mkOption {
       default = {};
 
-      type = pkgs.lib.types.attrsOf pkgs.lib.types.attrs;
+      type = types.attrsOf types.attrs;
 
       description = ''
         This option allows modules to define helper functions, constants, etc.
       '';
     };
+
+    dataPrefix = mkOption {
+      default = "/var";
+      type = types.path;
+      visible = false;
+      description = ''
+        Default prefix for data files, used by some modules.
+      '';
+    };
+
   };
 }
diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
index dc1a68aefbbf..65c53c164869 100644
--- a/nixos/modules/services/amqp/rabbitmq.nix
+++ b/nixos/modules/services/amqp/rabbitmq.nix
@@ -34,7 +34,7 @@ in {
 
       dataDir = mkOption {
         type = types.path;
-        default = "/var/lib/rabbitmq";
+        default = "${config.dataPrefix}/lib/rabbitmq";
         description = ''
           Data directory for rabbitmq.
         '';
diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
index b48d3a64767f..d6e747598da4 100644
--- a/nixos/modules/services/databases/couchdb.nix
+++ b/nixos/modules/services/databases/couchdb.nix
@@ -64,7 +64,7 @@ in {
 
       databaseDir = mkOption {
         type = types.path;
-        default = "/var/lib/couchdb";
+        default = "${config.dataPrefix}/lib/couchdb";
         description = ''
           Specifies location of CouchDB database files (*.couch named). This
           location should be writable and readable for the user the CouchDB
@@ -74,7 +74,7 @@ in {
 
       uriFile = mkOption {
         type = types.path;
-        default = "/var/run/couchdb/couchdb.uri";
+        default = "${config.dataPrefix}/run/couchdb/couchdb.uri";
         description = ''
           This file contains the full URI that can be used to access this
           instance of CouchDB. It is used to help discover the port CouchDB is
@@ -86,7 +86,7 @@ in {
 
       viewIndexDir = mkOption {
         type = types.path;
-        default = "/var/lib/couchdb";
+        default = "${config.dataPrefix}/lib/couchdb";
         description = ''
           Specifies location of CouchDB view index files. This location should
           be writable and readable for the user that runs the CouchDB service
@@ -112,7 +112,7 @@ in {
 
       logFile = mkOption {
         type = types.path;
-        default = "/var/log/couchdb.log";
+        default = "${config.dataPrefix}/log/couchdb.log";
         description = ''
           Specifies the location of file for logging output.
         '';
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index a83b1a110fed..86905dc28522 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -72,7 +72,7 @@ in
 
       dataDir = mkOption {
         type = types.path;
-        default = "/var/db/postgresql";
+        default = "${config.dataPrefix}/db/postgresql";
         description = ''
           Data directory for PostgreSQL.
         '';
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index d647301889af..4a61a15f9c6b 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -88,7 +88,7 @@ in {
 
     dataDir = mkOption {
       type = types.path;
-      default = "/var/lib/elasticsearch";
+      default = "${config.dataPrefix}/lib/elasticsearch";
       description = ''
         Data directory for elasticsearch.
       '';
