From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lemmy: fix nginx/gixy config errors
Date: Fri, 25 Dec 2026 00:45:38 +0000
Message-ID: <607093.patch.3f7e9680bf3e@nixpkgs.nixlore.dev>
In-Reply-To: <607093@nixpkgs.nixlore.dev>
References: <607093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607093/commits/3f7e9680bf3eefed9af62a7eaab86414fe6658c1
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx.conf is linted more aggressively after
<https://github.com/NixOS/nixpkgs/pull/471466> and largely doesn't
permit `if` inside of `location { ... }` blocks.

so: populate `$lemmy_proxypass` inside the outer `server { ... }` block
instead (`virtualHosts.*.extraConfig` in nixpkgs).

additionally, nixosTests.lemmy is modified slightly so as to support
both caddy and nginx. previously, the test stopped the UI and then
did `assert_http_code("${lemmyNodeName}/static/js/client.js", 200)`.
that's a UI file: the only reason it's reachable after stopping the UI
is because the caddy config special-cases `/static` to serve directly.
nginx does not special-case `/static`, so i moved that test to before we
stop the UI.
---
 nixos/modules/services/web-apps/lemmy.nix |  65 ++++----
 nixos/tests/lemmy.nix                     | 194 +++++++++++-----------
 2 files changed, 134 insertions(+), 125 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index accfe8a892bc..86ddb1022496 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -246,42 +246,45 @@ in
 
       services.nginx = lib.mkIf cfg.nginx.enable {
         enable = lib.mkDefault true;
-        virtualHosts."${cfg.settings.hostname}".locations =
+        virtualHosts."${cfg.settings.hostname}" =
           let
             ui = "http://127.0.0.1:${toString cfg.ui.port}";
             backend = "http://127.0.0.1:${toString cfg.settings.port}";
           in
           {
-            "~ ^/(api|pictrs|feeds|nodeinfo|.well-known)" = {
-              # backend requests
-              proxyPass = backend;
-              proxyWebsockets = true;
-              recommendedProxySettings = true;
-            };
-            "/" = {
-              # mixed frontend and backend requests, based on the request headers
-              extraConfig = ''
-                set $proxpass "${ui}";
-                if ($http_accept = "application/activity+json") {
-                  set $proxpass "${backend}";
-                }
-                if ($http_accept = "application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\"") {
-                  set $proxpass "${backend}";
-                }
-                if ($request_method = POST) {
-                  set $proxpass "${backend}";
-                }
-
-                # Cuts off the trailing slash on URLs to make them valid
-                rewrite ^(.+)/+$ $1 permanent;
-
-                proxy_pass $proxpass;
-                # Proxied `Host` header is required to validate ActivityPub HTTP signatures for incoming events.
-                # The other headers are optional, for the sake of better log data.
-                proxy_set_header X-Real-IP $remote_addr;
-                proxy_set_header Host $host;
-                proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
-              '';
+            # mixed frontend and backend requests, based on the request headers
+            extraConfig = ''
+              set $lemmy_proxypass "${ui}";
+              if ($http_accept = "application/activity+json") {
+                set $lemmy_proxypass "${backend}";
+              }
+              if ($http_accept = "application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\"") {
+                set $lemmy_proxypass "${backend}";
+              }
+              if ($request_method = POST) {
+                set $lemmy_proxypass "${backend}";
+              }
+            '';
+            locations = {
+              "~ ^/(api|pictrs|feeds|nodeinfo|.well-known)" = {
+                # backend requests
+                proxyPass = backend;
+                proxyWebsockets = true;
+                recommendedProxySettings = true;
+              };
+              "/" = {
+                extraConfig = ''
+                  # Cuts off the trailing slash on URLs to make them valid
+                  rewrite ^(.+)/+$ $1 permanent;
+
+                  proxy_pass $lemmy_proxypass;
+                  # Proxied `Host` header is required to validate ActivityPub HTTP signatures for incoming events.
+                  # The other headers are optional, for the sake of better log data.
+                  proxy_set_header X-Real-IP $remote_addr;
+                  proxy_set_header Host $host;
+                  proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
+                '';
+              };
             };
           };
       };
diff --git a/nixos/tests/lemmy.nix b/nixos/tests/lemmy.nix
index f5512b423496..8d6d0972e3a4 100644
--- a/nixos/tests/lemmy.nix
+++ b/nixos/tests/lemmy.nix
@@ -6,106 +6,112 @@ let
 
   mkTest =
     webserver:
-    runTest {
-      name = "lemmy-${webserver}";
-      meta = {
-        maintainers = with lib.maintainers; [
-          mightyiam
-          lucasew
-        ];
-        teams = [ lib.teams.ngi ];
-      };
-
-      nodes = {
-        client = { };
-
-        "${lemmyNodeName}" = {
-          services.lemmy = {
-            enable = true;
-            ui.port = uiPort;
-            database.createLocally = true;
-            settings = {
-              hostname = "http://${lemmyNodeName}";
-              port = backendPort;
-              # Without setup, the /feeds/* and /nodeinfo/* API endpoints won't return 200
-              setup = {
-                admin_username = "mightyiam";
-                site_name = "Lemmy FTW";
-                admin_email = "mightyiam@example.com";
+    runTest (
+      { config, ... }: {
+        name = "lemmy-${webserver}";
+        meta = {
+          maintainers = with lib.maintainers; [
+            mightyiam
+            lucasew
+          ];
+          teams = [ lib.teams.ngi ];
+        };
+
+        nodes = {
+          client = { };
+
+          "${lemmyNodeName}" = {
+            services.lemmy = {
+              enable = true;
+              ui.port = uiPort;
+              database.createLocally = true;
+              settings = {
+                hostname = "http://${lemmyNodeName}";
+                port = backendPort;
+                # Without setup, the /feeds/* and /nodeinfo/* API endpoints won't return 200
+                setup = {
+                  admin_username = "mightyiam";
+                  site_name = "Lemmy FTW";
+                  admin_email = "mightyiam@example.com";
+                };
               };
+              adminPasswordFile = /etc/lemmy-admin-password.txt;
+              ${webserver}.enable = true;
             };
-            adminPasswordFile = /etc/lemmy-admin-password.txt;
-            ${webserver}.enable = true;
-          };
 
-          environment.etc."lemmy-admin-password.txt".text = "ThisIsWhatIUseEverywhereTryIt";
+            environment.etc."lemmy-admin-password.txt".text = "ThisIsWhatIUseEverywhereTryIt";
 
-          networking.firewall.allowedTCPPorts = [ 80 ];
+            networking.firewall.allowedTCPPorts = [ 80 ];
 
-          # pict-rs seems to need more than 1025114112 bytes
-          virtualisation.memorySize = 2000;
+            # pict-rs seems to need more than 1025114112 bytes
+            virtualisation.memorySize = 2000;
+          };
         };
-      };
-
-      testScript = ''
-        server = ${lemmyNodeName}
-
-        with subtest("the merged config is secure"):
-            server.wait_for_unit("lemmy.service")
-            config_permissions = server.succeed("stat --format %A /run/lemmy/config.hjson").rstrip()
-            assert config_permissions == "-rw-------", f"merged config permissions {config_permissions} are insecure"
-            directory_permissions = server.succeed("stat --format %A /run/lemmy").rstrip()
-            assert directory_permissions[5] == directory_permissions[8] == "-", "merged config can be replaced"
-
-        with subtest("the backend starts and responds"):
-            server.wait_for_open_port(${toString backendPort})
-            # wait until succeeds, it just needs few seconds for migrations, but lets give it 50s max
-            server.wait_until_succeeds("curl --fail localhost:${toString backendPort}/api/v3/site", 50)
-
-        with subtest("the UI starts and responds"):
-            server.wait_for_unit("lemmy-ui.service")
-            server.wait_for_open_port(${toString uiPort})
-            server.succeed("curl --fail localhost:${toString uiPort}")
-
-        with subtest("Lemmy-UI responds through the ${webserver} reverse proxy"):
-            server.systemctl("start network-online.target")
-            server.wait_for_unit("network-online.target")
-            server.wait_for_unit("${webserver}.service")
-            server.wait_for_open_port(80)
-            body = server.execute("curl --fail --location ${lemmyNodeName}")[1]
-            assert "Lemmy" in body, f"String Lemmy not found in response for ${lemmyNodeName}: \n{body}"
-
-        with subtest("the server is exposed externally"):
-            client.systemctl("start network-online.target")
-            client.wait_for_unit("network-online.target")
-            client.succeed("curl -v --fail ${lemmyNodeName}")
-
-        with subtest("${webserver} correctly routes backend requests"):
-            # Make sure we are not hitting frontend
-            server.execute("systemctl stop lemmy-ui.service")
-
-            def assert_http_code(url, expected_http_code, extra_curl_args=""):
-                _, http_code = server.execute(f'curl --location --silent -o /dev/null {extra_curl_args} --fail --write-out "%{{http_code}}" {url}')
-                assert http_code == str(expected_http_code), f"expected http code {expected_http_code}, got {http_code}"
-
-            # ${webserver} responds with HTTP code 502 if it cannot handle the requested path
-            assert_http_code("${lemmyNodeName}/obviously-wrong-path/", 502)
-
-            assert_http_code("${lemmyNodeName}/static/js/client.js", 200)
-            assert_http_code("${lemmyNodeName}/api/v3/site", 200)
-
-            # A 404 confirms that the request goes to the backend
-            # No path can return 200 until after we upload an image to pict-rs
-            assert_http_code("${lemmyNodeName}/pictrs/", 404)
-
-            assert_http_code("${lemmyNodeName}/feeds/all.xml", 200)
-            assert_http_code("${lemmyNodeName}/nodeinfo/2.0.json", 200)
-
-            assert_http_code("${lemmyNodeName}/some-other-made-up-path/", 404, "-X POST")
-            assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/activity+json'")
-            assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\"'")
-      '';
-    };
+
+        testScript = ''
+          server = ${lemmyNodeName}
+
+          with subtest("the merged config is secure"):
+              server.wait_for_unit("lemmy.service")
+              config_permissions = server.succeed("stat --format %A /run/lemmy/config.hjson").rstrip()
+              assert config_permissions == "-rw-------", f"merged config permissions {config_permissions} are insecure"
+              directory_permissions = server.succeed("stat --format %A /run/lemmy").rstrip()
+              assert directory_permissions[5] == directory_permissions[8] == "-", "merged config can be replaced"
+
+          with subtest("the backend starts and responds"):
+              server.wait_for_open_port(${toString backendPort})
+              # wait until succeeds, it just needs few seconds for migrations, but lets give it 50s max
+              server.wait_until_succeeds("curl --fail localhost:${toString backendPort}/api/v3/site", 50)
+
+          with subtest("the UI starts and responds"):
+              server.wait_for_unit("lemmy-ui.service")
+              server.wait_for_open_port(${toString uiPort})
+              server.succeed("curl --fail localhost:${toString uiPort}")
+
+          with subtest("Lemmy-UI responds through the ${webserver} reverse proxy"):
+              server.systemctl("start network-online.target")
+              server.wait_for_unit("network-online.target")
+              server.wait_for_unit("${webserver}.service")
+              server.wait_for_open_port(80)
+              body = server.execute("curl --fail --location ${lemmyNodeName}")[1]
+              assert "Lemmy" in body, f"String Lemmy not found in response for ${lemmyNodeName}: \n{body}"
+
+          with subtest("the server is exposed externally"):
+              client.systemctl("start network-online.target")
+              client.wait_for_unit("network-online.target")
+              client.succeed("curl -v --fail ${lemmyNodeName}")
+
+          def assert_http_code(url, expected_http_code, extra_curl_args=""):
+              _, http_code = server.execute(f'curl --location --silent -o /dev/null {extra_curl_args} --fail --write-out "%{{http_code}}" {url}')
+              assert http_code == str(expected_http_code), f"expected http code {expected_http_code}, got {http_code}"
+
+          with subtest("${webserver} correctly routes ui requests"):
+              assert_http_code("${lemmyNodeName}/static/${
+                config.nodes.${lemmyNodeName}.services.lemmy.ui.package.version
+              }/js/client.js", 200)
+
+          with subtest("${webserver} correctly routes backend requests"):
+              # Make sure we are not hitting frontend
+              server.execute("systemctl stop lemmy-ui.service")
+
+              # ${webserver} responds with HTTP code 502 if it cannot handle the requested path
+              assert_http_code("${lemmyNodeName}/obviously-wrong-path/", 502)
+
+              assert_http_code("${lemmyNodeName}/api/v3/site", 200)
+
+              # A 404 confirms that the request goes to the backend
+              # No path can return 200 until after we upload an image to pict-rs
+              assert_http_code("${lemmyNodeName}/pictrs/", 404)
+
+              assert_http_code("${lemmyNodeName}/feeds/all.xml", 200)
+              assert_http_code("${lemmyNodeName}/nodeinfo/2.0.json", 200)
+
+              assert_http_code("${lemmyNodeName}/some-other-made-up-path/", 404, "-X POST")
+              assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/activity+json'")
+              assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\"'")
+        '';
+      }
+    );
 in
 {
   caddy = mkTest "caddy";
