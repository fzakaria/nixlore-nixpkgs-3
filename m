From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/misskey: add fulltextSearch option
Date: Sun, 15 Nov 2026 05:42:04 +0000
Message-ID: <588477.patch.59d475ef54ef@nixpkgs.nixlore.dev>
In-Reply-To: <588477@nixpkgs.nixlore.dev>
References: <588477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588477/commits/59d475ef54ef902f033b4e092dc22f42192ac2f4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115054204.BVITTiph69tsriJa9SU-DLQFQrFxdrtwxdR2PsydPnE@z>

- clean up obsolete json config
- improve service ordering

nixos/tests/misskey: test meilisearch integration

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/modules/services/web-apps/misskey.nix | 34 ++++++++++++++---
 nixos/tests/misskey.nix                     | 41 ++++++++++++++++++++-
 2 files changed, 69 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
index 99d346e6dc08..c87049e6f16a 100644
--- a/nixos/modules/services/web-apps/misskey.nix
+++ b/nixos/modules/services/web-apps/misskey.nix
@@ -125,6 +125,24 @@ let
           default = null;
           description = "`ioredis` options for timelines. See [`README`](https://github.com/redis/ioredis?tab=readme-ov-file#connect-to-redis) for reference.";
         };
+        fulltextSearch = lib.mkOption {
+          description = "Fulltext search options.";
+          type = lib.types.submodule {
+            freeformType = lib.types.attrsOf settingsFormat.type;
+            options = {
+              provider = lib.mkOption {
+                type = lib.types.enum [
+                  "sqlLike"
+                  "sqlPgroonga"
+                  "meilisearch"
+                ];
+                default = "sqlLike";
+                description = "The fulltext search provider to use.";
+              };
+            };
+          };
+          default = { };
+        };
         meilisearch = lib.mkOption {
           description = "Meilisearch connection options.";
           type = lib.types.nullOr (
@@ -300,10 +318,12 @@ in
       (lib.mkIf cfg.redis.createLocally { redis.host = lib.mkDefault "localhost"; })
       (lib.mkIf (cfg.redis.passwordFile != null) { redis.pass = lib.mkDefault "@REDIS_PASSWORD@"; })
       (lib.mkIf cfg.meilisearch.createLocally {
+        fulltextSearch.provider = lib.mkDefault "meilisearch";
         meilisearch = {
           host = lib.mkDefault "localhost";
           port = lib.mkDefault config.services.meilisearch.listenPort;
           ssl = lib.mkDefault false;
+          index = lib.mkDefault "misskey";
         };
       })
       (lib.mkIf (cfg.meilisearch.keyFile != null) {
@@ -320,8 +340,15 @@ in
       after = [
         "network-online.target"
         "postgresql.target"
-      ];
-      wants = [ "network-online.target" ];
+      ]
+      ++ lib.optional cfg.redis.createLocally "redis-misskey.service"
+      ++ lib.optional cfg.meilisearch.createLocally "meilisearch.service";
+      wants = [
+        "network-online.target"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target"
+      ++ lib.optional cfg.redis.createLocally "redis-misskey.service"
+      ++ lib.optional cfg.meilisearch.createLocally "meilisearch.service";
       wantedBy = [ "multi-user.target" ];
       environment = {
         MISSKEY_CONFIG_YML = "/run/misskey/default.yml";
@@ -329,9 +356,6 @@ in
       serviceConfig = {
         ExecStartPre = [
           "${lib.getExe' pkgs.coreutils "install"} -m 700 ${settingsFormat.generate "misskey-config.yml" cfg.settings} /run/misskey/default.yml"
-          "${lib.getExe' pkgs.coreutils "install"} -m 700 ${
-            (pkgs.formats.json { }).generate "misskey-config.json" cfg.settings
-          } /run/misskey/default.json"
         ]
         ++ (lib.optionals (cfg.database.passwordFile != null) [
           "${lib.getExe pkgs.replace-secret} '@DATABASE_PASSWORD@' '${cfg.database.passwordFile}' /run/misskey/default.yml"
diff --git a/nixos/tests/misskey.nix b/nixos/tests/misskey.nix
index 9afa7aa0cee4..d82b7f34473f 100644
--- a/nixos/tests/misskey.nix
+++ b/nixos/tests/misskey.nix
@@ -1,6 +1,8 @@
-{ lib, ... }:
+{ pkgs, lib, ... }:
 let
   port = 61812;
+  meiliMasterKey = "random-unsecure-test-master-key-10101010101";
+  meiliKeyFile = pkgs.writeText "meili-key" meiliMasterKey;
 in
 {
   name = "misskey";
@@ -8,6 +10,8 @@ in
   meta.maintainers = [ lib.maintainers.feathecutie ];
 
   nodes.machine = {
+    services.meilisearch.masterKeyFile = meiliKeyFile;
+
     services.misskey = {
       enable = true;
       settings = {
@@ -16,12 +20,47 @@ in
       };
       database.createLocally = true;
       redis.createLocally = true;
+      meilisearch = {
+        createLocally = true;
+        keyFile = meiliKeyFile;
+      };
     };
   };
 
   testScript = ''
+    import json
+
+    machine.wait_for_unit("meilisearch.service")
     machine.wait_for_unit("misskey.service")
+    machine.wait_for_open_port(7700)
     machine.wait_for_open_port(${toString port})
+
     machine.succeed("curl --fail http://localhost:${toString port}/")
+
+    meili_url = "http://localhost:7700"
+    meili_auth = "-H 'Authorization: Bearer ${meiliMasterKey}'"
+
+    def misskey_cmd(endpoint, data, token=None):
+        auth = f"-H 'Authorization: Bearer {token}' " if token else ""
+        return f"curl -fsS -H 'Content-Type: application/json' {auth}-d '{json.dumps(data)}' http://localhost:${toString port}/api/{endpoint}"
+
+    def misskey_post(endpoint, data, token=None):
+        output = machine.succeed(misskey_cmd(endpoint, data, token))
+        return json.loads(output) if output.strip() else {}
+
+    # check meilisearch is protected
+    machine.fail(f"curl --fail {meili_url}/indexes")
+    machine.wait_until_succeeds(f"curl --fail {meili_auth} {meili_url}/indexes/misskey---notes")
+
+    # login as admin
+    token = misskey_post("admin/accounts/create", {"username": "admin", "password": "nixosTestPassword123"})["token"]
+    misskey_post("admin/roles/update-default-policies", {"policies": {"canSearchNotes": True}}, token)
+
+    # create and verify a note can be accessed from search
+    note_text = "hello fulltext nixos meilisearch"
+    misskey_post("notes/create", {"text": note_text}, token)
+    machine.wait_until_succeeds(f"curl -fsS {meili_auth} '{meili_url}/indexes/misskey---notes/search?q=meilisearch' | grep -q '{note_text}'")
+    search_cmd = misskey_cmd("notes/search", {"query": "meilisearch"}, token)
+    machine.wait_until_succeeds(f"{search_cmd} | grep -q '{note_text}'")
   '';
 }
