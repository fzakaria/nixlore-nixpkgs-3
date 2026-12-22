From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stash: allow running without authentication
Date: Tue, 22 Dec 2026 21:13:18 +0000
Message-ID: <606145.patch.dad5ecead562@nixpkgs.nixlore.dev>
In-Reply-To: <606145@nixpkgs.nixlore.dev>
References: <606145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606145/commits/dad5ecead56239a5fef9da849d601e424f66f4dd
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/modules/services/web-apps/stash.nix |  60 ++++++--
 nixos/tests/stash.nix                     | 173 +++++++++++++++-------
 2 files changed, 164 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..5c6eb3b5faa1 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -6,6 +6,7 @@
 }:
 let
   inherit (lib)
+    defaultTo
     getExe
     literalExpression
     mkEnableOption
@@ -18,6 +19,17 @@ let
     ;
 
   cfg = config.services.stash;
+  settings = lib.filterAttrs (
+    name: value:
+    !builtins.elem name [
+      "jwt_secret_key"
+      "session_store_key"
+    ]
+    || value != null
+  ) cfg.settings;
+  preserveKeys =
+    (cfg.jwtSecretKeyFile == null && !(settings ? jwt_secret_key))
+    || (cfg.sessionStoreKeyFile == null && !(settings ? session_store_key));
 
   stashType = types.submodule {
     options = {
@@ -87,7 +99,7 @@ let
   };
 
   settingsFormat = pkgs.formats.yaml { };
-  settingsFile = settingsFormat.generate "config.yml" cfg.settings;
+  settingsFile = settingsFormat.generate "config.yml" settings;
   settingsType = types.submodule {
     freeformType = settingsFormat.type;
 
@@ -432,12 +444,21 @@ in
       };
 
       jwtSecretKeyFile = mkOption {
-        type = types.path;
-        description = "Path to file containing a secret used to sign JWT tokens.";
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Path to file containing a secret used to sign JWT tokens.
+          If null, no JWT secret key is supplied by this option.
+        '';
       };
+
       sessionStoreKeyFile = mkOption {
-        type = types.path;
-        description = "Path to file containing a secret for session store.";
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Path to file containing a secret for session store.
+          If null, no session store key is supplied by this option.
+        '';
       };
 
       mutableSettings = mkOption {
@@ -445,6 +466,7 @@ in
           Whether the Stash config.yml is writeable by Stash.
 
           If `false`, Any config changes done from within Stash UI will be temporary and reset to those defined in {option}`services.stash.settings` upon `Stash.service` restart.
+          JWT and session store keys are preserved unless explicitly configured.
           If `true`, the {option}`services.stash.settings` will only be used to initialize the Stash configuration if it does not exist, and are subsequently ignored.
         '';
         type = types.bool;
@@ -512,19 +534,33 @@ in
           ExecStartPre = pkgs.writers.writeBash "stash-setup.bash" (
             ''
               install -d ${cfg.settings.generated}
-              if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
+              if [[ -z "${toString cfg.mutableSettings}" || ! -f "$STASH_CONFIG_FILE" ]]; then
+                previous=/dev/null
+                ${optionalString preserveKeys ''
+                  if [[ -f "$STASH_CONFIG_FILE" ]]; then
+                    previous="$STASH_CONFIG_FILE"
+                  fi
+                ''}
+                tmp=$(mktemp "$STASH_CONFIG_FILE.XXXXXX")
+                trap 'rm -f "$tmp"' EXIT
                 env \
-                  password=$(< ${cfg.passwordFile}) \
-                  jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
-                  sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
+                  password=$(< ${defaultTo "/dev/null" cfg.passwordFile}) \
+                  jwtSecretKeyFile=$(< ${defaultTo "/dev/null" cfg.jwtSecretKeyFile}) \
+                  sessionStoreKeyFile=$(< ${defaultTo "/dev/null" cfg.sessionStoreKeyFile}) \
                   ${lib.getExe pkgs.yq-go} '
-                    .jwt_secret_key = strenv(jwtSecretKeyFile) |
-                    .session_store_key = strenv(sessionStoreKeyFile) |
+                    (. // {} | pick(["jwt_secret_key", "session_store_key"])) * load("${settingsFile}") |
+                    ${optionalString (cfg.jwtSecretKeyFile != null) ''
+                      .jwt_secret_key = strenv(jwtSecretKeyFile) |
+                    ''}
+                    ${optionalString (cfg.sessionStoreKeyFile != null) ''
+                      .session_store_key = strenv(sessionStoreKeyFile) |
+                    ''}
                     (
                       strenv(password) as $password |
                       with(select($password != ""); .password = $password)
                     )
-                  ' ${settingsFile} > ${cfg.dataDir}/config.yml
+                  ' "$previous" > "$tmp" || exit 1
+                mv "$tmp" "$STASH_CONFIG_FILE" || exit 1
               fi
             ''
             + optionalString cfg.mutablePlugins ''
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 838a5e8a43c6..355092755b08 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -4,77 +4,136 @@ import ./make-test-python.nix (
     port = 1234;
     dataDir = "/stash";
   in
-  { pkgs, ... }:
+  { pkgs, lib, ... }:
   {
     name = "stash";
     meta.maintainers = pkgs.stash.meta.maintainers;
 
-    nodes.machine = {
-      services.stash = {
-        inherit dataDir;
-        enable = true;
+    nodes =
+      let
+        config = {
+          services.stash = {
+            inherit dataDir;
+            enable = true;
+            mutableSettings = false;
 
-        username = "test";
-        passwordFile = pkgs.writeText "stash-password" "MyPassword";
+            plugins =
+              let
+                src = pkgs.fetchFromGitHub {
+                  owner = "stashapp";
+                  repo = "CommunityScripts";
+                  rev = "9b6fac4934c2fac2ef0859ea68ebee5111fc5be5";
+                  hash = "sha256-PO3J15vaA7SD4r/LyHlXjnpaeYAN9Q++O94bIWdz7OA=";
+                };
+              in
+              [
+                (pkgs.runCommand "stashNotes" { inherit src; } ''
+                  mkdir -p $out/plugins
+                  cp -r $src/plugins/stashNotes $out/plugins/stashNotes
+                '')
+                (pkgs.runCommand "Theme-Plex" { inherit src; } ''
+                  mkdir -p $out/plugins
+                  cp -r $src/themes/Theme-Plex $out/plugins/Theme-Plex
+                '')
+              ];
 
-        jwtSecretKeyFile = pkgs.writeText "jwt_secret_key" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-        sessionStoreKeyFile = pkgs.writeText "session_store_key" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+            mutableScrapers = true;
+            scrapers =
+              let
+                src = pkgs.fetchFromGitHub {
+                  owner = "stashapp";
+                  repo = "CommunityScrapers";
+                  rev = "2ece82d17ddb0952c16842b0775274bcda598d81";
+                  hash = "sha256-AEmnvM8Nikhue9LNF9dkbleYgabCvjKHtzFpMse4otM=";
+                };
+              in
+              [
+                (pkgs.runCommand "FTV" { inherit src; } ''
+                  mkdir -p $out/scrapers/FTV
+                  cp -r $src/scrapers/FTV.yml $out/scrapers/FTV
+                '')
+              ];
 
-        plugins =
-          let
-            src = pkgs.fetchFromGitHub {
-              owner = "stashapp";
-              repo = "CommunityScripts";
-              rev = "9b6fac4934c2fac2ef0859ea68ebee5111fc5be5";
-              hash = "sha256-PO3J15vaA7SD4r/LyHlXjnpaeYAN9Q++O94bIWdz7OA=";
-            };
-          in
-          [
-            (pkgs.runCommand "stashNotes" { inherit src; } ''
-              mkdir -p $out/plugins
-              cp -r $src/plugins/stashNotes $out/plugins/stashNotes
-            '')
-            (pkgs.runCommand "Theme-Plex" { inherit src; } ''
-              mkdir -p $out/plugins
-              cp -r $src/themes/Theme-Plex $out/plugins/Theme-Plex
-            '')
-          ];
-
-        mutableScrapers = true;
-        scrapers =
-          let
-            src = pkgs.fetchFromGitHub {
-              owner = "stashapp";
-              repo = "CommunityScrapers";
-              rev = "2ece82d17ddb0952c16842b0775274bcda598d81";
-              hash = "sha256-AEmnvM8Nikhue9LNF9dkbleYgabCvjKHtzFpMse4otM=";
+            settings = {
+              inherit host port;
+
+              stash = [ { path = "/srv"; } ];
             };
-          in
-          [
-            (pkgs.runCommand "FTV" { inherit src; } ''
-              mkdir -p $out/scrapers/FTV
-              cp -r $src/scrapers/FTV.yml $out/scrapers/FTV
-            '')
-          ];
-
-        settings = {
-          inherit host port;
-
-          stash = [ { path = "/srv"; } ];
+          };
+        };
+      in
+      {
+        unauthenticated = lib.recursiveUpdate config {
+          services.stash.settings = {
+            jwt_secret_key = null;
+            session_store_key = null;
+          };
+        };
+        authenticated = lib.recursiveUpdate config {
+          services.stash = {
+            username = "test";
+            passwordFile = pkgs.writeText "stash-password" "MyPassword";
+            jwtSecretKeyFile = pkgs.writeText "jwt_secret_key" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+            sessionStoreKeyFile = pkgs.writeText "session_store_key" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+          };
         };
       };
-    };
 
     testScript = ''
-      machine.wait_for_unit("stash.service")
-      machine.wait_for_open_port(${toString port}, "${host}")
-      machine.succeed("curl --fail http://${host}:${toString port}/")
+      import json
+
+      machines = [ authenticated, unauthenticated ]
+
+      start_all()
+
+      for m in machines:
+        m.wait_for_unit("stash.service")
+        m.wait_for_open_port(${toString port}, "${host}")
+        m.succeed("curl --fail http://${host}:${toString port}/")
+
+      read_keys = (
+        "${lib.getExe pkgs.yq-go} -e -o=json "
+        "'[.jwt_secret_key, .session_store_key]' ${dataDir}/config.yml"
+      )
+
+      with subtest("Null key settings preserve generated keys across restarts"):
+        keys = json.loads(unauthenticated.succeed(read_keys))
+        assert all(keys)
+        unauthenticated.succeed("echo 'temporary: true' >> ${dataDir}/config.yml")
+        unauthenticated.succeed("systemctl restart stash.service")
+        unauthenticated.wait_for_open_port(${toString port}, "${host}")
+        assert json.loads(unauthenticated.succeed(read_keys)) == keys
+        unauthenticated.fail("grep '^temporary:' ${dataDir}/config.yml")
+
+      with subtest("Explicit keys allow recovery from a malformed configuration"):
+        authenticated.succeed("systemctl stop stash.service")
+        authenticated.succeed("echo 'invalid: [' > ${dataDir}/config.yml")
+        authenticated.succeed("systemctl start stash.service")
+        authenticated.wait_for_open_port(${toString port}, "${host}")
+        assert json.loads(authenticated.succeed(read_keys)) == ["a" * 60, "b" * 60]
 
       with subtest("Test plugins/scrapers"):
-        with subtest("mutable plugins directory should not exist"):
-          machine.fail("test -d ${dataDir}/plugins")
-        with subtest("mutable scrapers directory should exist and scraper FTV should be linked"):
-          machine.succeed("test -L ${dataDir}/scrapers/FTV")
+        for m in machines:
+          with subtest("mutable plugins directory should not exist"):
+            m.fail("test -d ${dataDir}/plugins")
+          with subtest("mutable scrapers directory should exist and scraper FTV should be linked"):
+            m.succeed("test -L ${dataDir}/scrapers/FTV")
+
+      with subtest("Test authentication"):
+        query = (
+          "curl --silent --show-error "
+          "-H 'Content-Type: application/json' "
+          """-d '{"query": "{findScenes { count } }"}' """
+          "http://${host}:${toString port}/graphql"
+        )
+
+        response = json.loads(unauthenticated.succeed(query + " --fail"))
+        assert response["data"]["findScenes"]["count"] == 0, response
+
+        status = authenticated.succeed(
+          query + " --output /dev/null --write-out '%{http_code}'"
+        )
+        assert status.strip() == "401", f"Expected HTTP 401, got {status}"
     '';
   }
 )
