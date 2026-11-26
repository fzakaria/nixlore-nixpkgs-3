From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.wiki-js: refactor to test wiki-js and wiki-js_3
Date: Thu, 26 Nov 2026 14:40:32 +0000
Message-ID: <593662.patch.4fcac4c1f5a0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/4fcac4c1f5a0c9282a6ae351d3b160ddc64ec06c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |   2 +-
 nixos/tests/wiki-js.nix               | 169 --------------------------
 nixos/tests/wiki-js/common.nix        |  34 ++++++
 nixos/tests/wiki-js/default.nix       |   5 +
 nixos/tests/wiki-js/v2.nix            | 142 ++++++++++++++++++++++
 nixos/tests/wiki-js/v3.nix            | 124 +++++++++++++++++++
 pkgs/by-name/wi/wiki-js/package.nix   |   2 +-
 pkgs/by-name/wi/wiki-js_3/package.nix |   7 +-
 8 files changed, 312 insertions(+), 173 deletions(-)
 delete mode 100644 nixos/tests/wiki-js.nix
 create mode 100644 nixos/tests/wiki-js/common.nix
 create mode 100644 nixos/tests/wiki-js/default.nix
 create mode 100644 nixos/tests/wiki-js/v2.nix
 create mode 100644 nixos/tests/wiki-js/v3.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..595dd5b564fa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2058,7 +2058,7 @@ in
   whoami = runTest ./whoami.nix;
   whois = runTest ./whois.nix;
   whoogle-search = runTest ./whoogle-search.nix;
-  wiki-js = runTest ./wiki-js.nix;
+  wiki-js = import ./wiki-js { inherit runTest; };
   windmill = import ./windmill {
     inherit runTest;
   };
diff --git a/nixos/tests/wiki-js.nix b/nixos/tests/wiki-js.nix
deleted file mode 100644
index 9129ca688dcc..000000000000
--- a/nixos/tests/wiki-js.nix
+++ /dev/null
@@ -1,169 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "wiki-js";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      virtualisation.memorySize = 2047;
-      services.wiki-js = {
-        enable = true;
-        settings.db.host = "/run/postgresql";
-        settings.db.user = "wiki-js";
-        settings.db.db = "wiki-js";
-        settings.logLevel = "debug";
-      };
-      services.postgresql = {
-        enable = true;
-        ensureDatabases = [ "wiki-js" ];
-        ensureUsers = [
-          {
-            name = "wiki-js";
-            ensureDBOwnership = true;
-          }
-        ];
-      };
-      systemd.services.wiki-js = {
-        requires = [ "postgresql.target" ];
-        after = [ "postgresql.target" ];
-      };
-      environment.systemPackages = with pkgs; [ jq ];
-    };
-
-  testScript =
-    let
-      payloads.finalize = pkgs.writeText "finalize.json" (
-        builtins.toJSON {
-          adminEmail = "webmaster@example.com";
-          adminPassword = "notapassword";
-          adminPasswordConfirm = "notapassword";
-          siteUrl = "http://localhost:3000";
-          telemetry = false;
-        }
-      );
-      payloads.login = pkgs.writeText "login.json" (
-        builtins.toJSON [
-          {
-            operationName = null;
-            extensions = { };
-            query = ''
-              mutation ($username: String!, $password: String!, $strategy: String!) {
-                authentication {
-                  login(username: $username, password: $password, strategy: $strategy) {
-                    responseResult {
-                      succeeded
-                      errorCode
-                      slug
-                      message
-                      __typename
-                    }
-                    jwt
-                    mustChangePwd
-                    mustProvideTFA
-                    mustSetupTFA
-                    continuationToken
-                    redirect
-                    tfaQRImage
-                    __typename
-                  }
-                  __typename
-                }
-              }
-            '';
-            variables = {
-              password = "notapassword";
-              strategy = "local";
-              username = "webmaster@example.com";
-            };
-          }
-        ]
-      );
-      payloads.content = pkgs.writeText "content.json" (
-        builtins.toJSON [
-          {
-            extensions = { };
-            operationName = null;
-            query = ''
-              mutation ($content: String!, $description: String!, $editor: String!, $isPrivate: Boolean!, $isPublished: Boolean!, $locale: String!, $path: String!, $publishEndDate: Date, $publishStartDate: Date, $scriptCss: String, $scriptJs: String, $tags: [String]!, $title: String!) {
-                pages {
-                  create(content: $content, description: $description, editor: $editor, isPrivate: $isPrivate, isPublished: $isPublished, locale: $locale, path: $path, publishEndDate: $publishEndDate, publishStartDate: $publishStartDate, scriptCss: $scriptCss, scriptJs: $scriptJs, tags: $tags, title: $title) {
-                    responseResult {
-                      succeeded
-                      errorCode
-                      slug
-                      message
-                      __typename
-                    }
-                    page {
-                      id
-                      updatedAt
-                      __typename
-                    }
-                    __typename
-                  }
-                  __typename
-                }
-              }
-            '';
-            variables = {
-              content = "# Header\n\nHello world!";
-              description = "";
-              editor = "markdown";
-              isPrivate = false;
-              isPublished = true;
-              locale = "en";
-              path = "home";
-              publishEndDate = "";
-              publishStartDate = "";
-              scriptCss = "";
-              scriptJs = "";
-              tags = [ ];
-              title = "Hello world";
-            };
-          }
-        ]
-      );
-    in
-    ''
-      machine.start()
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_open_port(3000)
-
-      machine.succeed("curl -sSf localhost:3000")
-
-      with subtest("Setup"):
-          result = machine.succeed(
-              "curl -sSf localhost:3000/finalize -X POST -d "
-              + "@${payloads.finalize} -H 'Content-Type: application/json' "
-              + "| jq .ok | xargs echo"
-          )
-          assert result.strip() == "true", f"Expected true, got {result}"
-
-          # During the setup the service gets restarted, so we use this
-          # to check if the setup is done.
-          machine.wait_until_fails("curl -sSf localhost:3000")
-          machine.wait_until_succeeds("curl -sSf localhost:3000")
-
-      with subtest("Base functionality"):
-          auth = machine.succeed(
-              "curl -sSf localhost:3000/graphql -X POST "
-              + "-d @${payloads.login} -H 'Content-Type: application/json' "
-              + "| jq '.[0].data.authentication.login.jwt' | xargs echo"
-          ).strip()
-
-          assert auth
-
-          create = machine.succeed(
-              "curl -sSf localhost:3000/graphql -X POST "
-              + "-d @${payloads.content} -H 'Content-Type: application/json' "
-              + f"-H 'Authorization: Bearer {auth}' "
-              + "| jq '.[0].data.pages.create.responseResult.succeeded'|xargs echo"
-          )
-          assert create.strip() == "true", f"Expected true, got {create}"
-
-      machine.shutdown()
-    '';
-}
diff --git a/nixos/tests/wiki-js/common.nix b/nixos/tests/wiki-js/common.nix
new file mode 100644
index 000000000000..370c74f9886f
--- /dev/null
+++ b/nixos/tests/wiki-js/common.nix
@@ -0,0 +1,34 @@
+{ pkgs, ... }:
+{
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      virtualisation.memorySize = 2047;
+      services.wiki-js = {
+        enable = true;
+        settings.db.host = "/run/postgresql";
+        settings.db.user = "wiki-js";
+        settings.db.db = "wiki-js";
+        settings.logLevel = "debug";
+      };
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "wiki-js" ];
+        ensureUsers = [
+          {
+            name = "wiki-js";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+      systemd.services.wiki-js = {
+        requires = [ "postgresql.target" ];
+        after = [ "postgresql.target" ];
+      };
+      environment.systemPackages = with pkgs; [ jq ];
+    };
+}
diff --git a/nixos/tests/wiki-js/default.nix b/nixos/tests/wiki-js/default.nix
new file mode 100644
index 000000000000..8045ec4d029f
--- /dev/null
+++ b/nixos/tests/wiki-js/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+{
+  v2 = runTest ./v2.nix;
+  v3 = runTest ./v3.nix;
+}
diff --git a/nixos/tests/wiki-js/v2.nix b/nixos/tests/wiki-js/v2.nix
new file mode 100644
index 000000000000..fbc1f103ce01
--- /dev/null
+++ b/nixos/tests/wiki-js/v2.nix
@@ -0,0 +1,142 @@
+{ pkgs, ... }:
+{
+  name = "wiki-js-v2";
+
+  imports = [ ./common.nix ];
+
+  nodes.machine.services.wiki-js.package = pkgs.wiki-js;
+
+  testScript =
+    let
+      payloads.finalize = pkgs.writeText "finalize.json" (
+        builtins.toJSON {
+          adminEmail = "webmaster@example.com";
+          adminPassword = "notapassword";
+          adminPasswordConfirm = "notapassword";
+          siteUrl = "http://localhost:3000";
+          telemetry = false;
+        }
+      );
+      payloads.login = pkgs.writeText "login.json" (
+        builtins.toJSON [
+          {
+            operationName = null;
+            extensions = { };
+            query = ''
+              mutation ($username: String!, $password: String!, $strategy: String!) {
+                authentication {
+                  login(username: $username, password: $password, strategy: $strategy) {
+                    responseResult {
+                      succeeded
+                      errorCode
+                      slug
+                      message
+                      __typename
+                    }
+                    jwt
+                    mustChangePwd
+                    mustProvideTFA
+                    mustSetupTFA
+                    continuationToken
+                    redirect
+                    tfaQRImage
+                    __typename
+                  }
+                  __typename
+                }
+              }
+            '';
+            variables = {
+              password = "notapassword";
+              strategy = "local";
+              username = "webmaster@example.com";
+            };
+          }
+        ]
+      );
+      payloads.content = pkgs.writeText "content.json" (
+        builtins.toJSON [
+          {
+            extensions = { };
+            operationName = null;
+            query = ''
+              mutation ($content: String!, $description: String!, $editor: String!, $isPrivate: Boolean!, $isPublished: Boolean!, $locale: String!, $path: String!, $publishEndDate: Date, $publishStartDate: Date, $scriptCss: String, $scriptJs: String, $tags: [String]!, $title: String!) {
+                pages {
+                  create(content: $content, description: $description, editor: $editor, isPrivate: $isPrivate, isPublished: $isPublished, locale: $locale, path: $path, publishEndDate: $publishEndDate, publishStartDate: $publishStartDate, scriptCss: $scriptCss, scriptJs: $scriptJs, tags: $tags, title: $title) {
+                    responseResult {
+                      succeeded
+                      errorCode
+                      slug
+                      message
+                      __typename
+                    }
+                    page {
+                      id
+                      updatedAt
+                      __typename
+                    }
+                    __typename
+                  }
+                  __typename
+                }
+              }
+            '';
+            variables = {
+              content = "# Header\n\nHello world!";
+              description = "";
+              editor = "markdown";
+              isPrivate = false;
+              isPublished = true;
+              locale = "en";
+              path = "home";
+              publishEndDate = "";
+              publishStartDate = "";
+              scriptCss = "";
+              scriptJs = "";
+              tags = [ ];
+              title = "Hello world";
+            };
+          }
+        ]
+      );
+    in
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(3000)
+
+      machine.succeed("curl -sSf localhost:3000")
+
+      with subtest("Setup"):
+          result = machine.succeed(
+              "curl -sSf localhost:3000/finalize -X POST -d "
+              + "@${payloads.finalize} -H 'Content-Type: application/json' "
+              + "| jq .ok | xargs echo"
+          )
+          assert result.strip() == "true", f"Expected true, got {result}"
+
+          # During the setup the service gets restarted, so we use this
+          # to check if the setup is done.
+          machine.wait_until_fails("curl -sSf localhost:3000")
+          machine.wait_until_succeeds("curl -sSf localhost:3000")
+
+      with subtest("Base functionality"):
+          auth = machine.succeed(
+              "curl -sSf localhost:3000/graphql -X POST "
+              + "-d @${payloads.login} -H 'Content-Type: application/json' "
+              + "| jq '.[0].data.authentication.login.jwt' | xargs echo"
+          ).strip()
+
+          assert auth
+
+          create = machine.succeed(
+              "curl -sSf localhost:3000/graphql -X POST "
+              + "-d @${payloads.content} -H 'Content-Type: application/json' "
+              + f"-H 'Authorization: Bearer {auth}' "
+              + "| jq '.[0].data.pages.create.responseResult.succeeded'|xargs echo"
+          )
+          assert create.strip() == "true", f"Expected true, got {create}"
+
+      machine.shutdown()
+    '';
+}
diff --git a/nixos/tests/wiki-js/v3.nix b/nixos/tests/wiki-js/v3.nix
new file mode 100644
index 000000000000..6d081aae008d
--- /dev/null
+++ b/nixos/tests/wiki-js/v3.nix
@@ -0,0 +1,124 @@
+{ pkgs, ... }:
+{
+  name = "wiki-js-v3";
+
+  imports = [ ./common.nix ];
+
+  nodes.machine.services.wiki-js.package = pkgs.wiki-js_3;
+
+  testScript =
+    let
+      payloads.changePassword = pkgs.writeText "changePassword.json" (
+        builtins.toJSON {
+          newPassword = "12345678";
+        }
+      );
+      payloads.login = pkgs.writeText "login.json" (
+        builtins.toJSON {
+          username = "admin@example.com";
+          password = "12345678";
+        }
+      );
+
+      payloads.content = pkgs.writeText "content.json" (
+        builtins.toJSON {
+          alias = "";
+          allowBacklinks = true;
+          allowComments = true;
+          allowContributions = true;
+          allowGlossaryLinks = true;
+          allowRatings = true;
+
+          content = ''
+            # Header
+
+            Hello world!
+          '';
+
+          description = "Welcome to my wiki!";
+          icon = "mdi:file-document-outline";
+          iconColor = "";
+
+          isBrowsable = true;
+          isSearchable = true;
+          isTemplate = false;
+
+          localeRelations = [ ];
+          password = "";
+          publishEndDate = "";
+          publishStartDate = "";
+          publishState = "published";
+
+          relations = [ ];
+
+          scriptJsLoad = "";
+          scriptJsUnload = "";
+          scriptCss = "";
+
+          showLastEditedBy = true;
+          showSidebar = true;
+          showTags = true;
+          showToc = true;
+
+          tags = [ ];
+          title = "Hello world";
+
+          tocDepth = {
+            min = 1;
+            max = 2;
+          };
+
+          reasonForChange = "";
+          locale = "en";
+          path = "home";
+          editor = "markdown";
+        }
+      );
+    in
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(3000)
+
+      machine.succeed("curl -sSf localhost:3000")
+      site_id = machine.succeed("curl -sSf localhost:3000/_api/bootstrap?hostname=localhost | jq -j .site.id")
+      strategy_id = machine.succeed("curl -sSf localhost:3000/_api/bootstrap?hostname=localhost | jq -j .site.authStrategies[0].id")
+      with subtest("Setup"):
+          login_continuation_token = machine.succeed(
+              f"jq --arg strategyid {strategy_id} '.strategyId = $strategyid' ${payloads.login} "
+              + f"| curl -sSf localhost:3000/_api/sites/{site_id}/auth/login -X PUT -d "
+              + "@- -H 'Content-Type: application/json' "
+              + "| jq -j .continuationToken"
+          )
+
+          result = machine.succeed(
+              f"jq --arg strategyid {strategy_id} --arg continuationtoken {login_continuation_token} '.strategyId = $strategyid | .continuationToken = $continuationtoken' ${payloads.changePassword} "
+              + f"| curl -d @- -sSf localhost:3000/_api/sites/{site_id}/auth/changePassword -X PUT "
+              + "-H 'Content-Type: application/json' "
+              + "| jq .ok | xargs echo"
+          )
+          assert result.strip() == "true", f"Expected true, got {result}"
+
+          machine.wait_until_succeeds("curl -sSf localhost:3000")
+
+      with subtest("Base functionality"):
+          auth = machine.succeed(
+              f"jq --arg strategyid {strategy_id} '.strategyId = $strategyid' ${payloads.login} "
+              + f"| curl -c /tmp/cookies.txt -sSf localhost:3000/_api/sites/{site_id}/auth/login -X PUT -d "
+              + "@- -H 'Content-Type: application/json' "
+              + "| jq -j .ok"
+          )
+
+          assert auth.strip() == "true", f"Expected true, got {result}"
+
+          create = machine.succeed(
+              f"curl -b /tmp/cookies.txt -sSf localhost:3000/_api/sites/{site_id}/pages -X POST "
+              + "-d @${payloads.content} -H 'Content-Type: application/json' "
+              + "| jq -j '.ok'"
+          )
+
+          assert create.strip() == "true", f"Expected true, got {create}"
+
+      machine.shutdown()
+    '';
+}
diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index 0043bb5ff201..0b04af51dd63 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests = { inherit (nixosTests) wiki-js; };
+    tests = { inherit (nixosTests.wiki-js) v2; };
     updateScript = ./update.sh;
   };
 
diff --git a/pkgs/by-name/wi/wiki-js_3/package.nix b/pkgs/by-name/wi/wiki-js_3/package.nix
index 77612b3e96fb..b889a529ab2b 100644
--- a/pkgs/by-name/wi/wiki-js_3/package.nix
+++ b/pkgs/by-name/wi/wiki-js_3/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests = { inherit (nixosTests) wiki-js_3; };
+    tests = { inherit (nixosTests.wiki-js) v3; };
     updateScript = nix-update-script { };
   };
 
@@ -88,6 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://js.wiki/";
     description = "Modern and powerful wiki app built on Node.js";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ minosimo Merded ];
+    maintainers = with lib.maintainers; [
+      minosimo
+      Merded
+    ];
   };
 })
