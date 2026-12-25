From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lemmy: test nginx integration, not just caddy
Date: Fri, 25 Dec 2026 00:45:37 +0000
Message-ID: <607093.patch.97beab14fa41@nixpkgs.nixlore.dev>
In-Reply-To: <607093@nixpkgs.nixlore.dev>
References: <607093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607093/commits/97beab14fa418c4a247704df03cd99be64262ea6
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

N.B.: `nixosTests.lemmy.nginx` currently fails, due to a nginx.conf
lint failure. this will be fixed in the next commit.
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/lemmy.nix     | 199 ++++++++++++++++++++------------------
 2 files changed, 104 insertions(+), 97 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 95c01bfbcc4b..9f1562c33588 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1036,7 +1036,7 @@ in
   lavalink = runTest ./lavalink.nix;
   leaps = runTest ./leaps.nix;
   legit = runTest ./legit.nix;
-  lemmy = runTest ./lemmy.nix;
+  lemmy = import ./lemmy.nix { inherit lib runTest; };
   lemurs = runTest ./lemurs/lemurs.nix;
   lemurs-wayland = runTest ./lemurs/lemurs-wayland.nix;
   lemurs-wayland-script = runTest ./lemurs/lemurs-wayland-script.nix;
diff --git a/nixos/tests/lemmy.nix b/nixos/tests/lemmy.nix
index 475aee3e2890..f5512b423496 100644
--- a/nixos/tests/lemmy.nix
+++ b/nixos/tests/lemmy.nix
@@ -1,106 +1,113 @@
-{ pkgs, lib, ... }:
+{ lib, runTest }:
 let
   uiPort = 1234;
   backendPort = 5678;
   lemmyNodeName = "server";
-in
-{
-  name = "lemmy";
-  meta = {
-    maintainers = with lib.maintainers; [
-      mightyiam
-      lucasew
-    ];
-    teams = [ lib.teams.ngi ];
-  };
-
-  nodes = {
-    client = { };
-
-    "${lemmyNodeName}" = {
-      services.lemmy = {
-        enable = true;
-        ui.port = uiPort;
-        database.createLocally = true;
-        settings = {
-          hostname = "http://${lemmyNodeName}";
-          port = backendPort;
-          # Without setup, the /feeds/* and /nodeinfo/* API endpoints won't return 200
-          setup = {
-            admin_username = "mightyiam";
-            site_name = "Lemmy FTW";
-            admin_email = "mightyiam@example.com";
-          };
-        };
-        adminPasswordFile = /etc/lemmy-admin-password.txt;
-        caddy.enable = true;
+
+  mkTest =
+    webserver:
+    runTest {
+      name = "lemmy-${webserver}";
+      meta = {
+        maintainers = with lib.maintainers; [
+          mightyiam
+          lucasew
+        ];
+        teams = [ lib.teams.ngi ];
       };
 
-      environment.etc."lemmy-admin-password.txt".text = "ThisIsWhatIUseEverywhereTryIt";
+      nodes = {
+        client = { };
+
+        "${lemmyNodeName}" = {
+          services.lemmy = {
+            enable = true;
+            ui.port = uiPort;
+            database.createLocally = true;
+            settings = {
+              hostname = "http://${lemmyNodeName}";
+              port = backendPort;
+              # Without setup, the /feeds/* and /nodeinfo/* API endpoints won't return 200
+              setup = {
+                admin_username = "mightyiam";
+                site_name = "Lemmy FTW";
+                admin_email = "mightyiam@example.com";
+              };
+            };
+            adminPasswordFile = /etc/lemmy-admin-password.txt;
+            ${webserver}.enable = true;
+          };
+
+          environment.etc."lemmy-admin-password.txt".text = "ThisIsWhatIUseEverywhereTryIt";
+
+          networking.firewall.allowedTCPPorts = [ 80 ];
 
-      networking.firewall.allowedTCPPorts = [ 80 ];
+          # pict-rs seems to need more than 1025114112 bytes
+          virtualisation.memorySize = 2000;
+        };
+      };
 
-      # pict-rs seems to need more than 1025114112 bytes
-      virtualisation.memorySize = 2000;
+      testScript = ''
+        server = ${lemmyNodeName}
+
+        with subtest("the merged config is secure"):
+            server.wait_for_unit("lemmy.service")
+            config_permissions = server.succeed("stat --format %A /run/lemmy/config.hjson").rstrip()
+            assert config_permissions == "-rw-------", f"merged config permissions {config_permissions} are insecure"
+            directory_permissions = server.succeed("stat --format %A /run/lemmy").rstrip()
+            assert directory_permissions[5] == directory_permissions[8] == "-", "merged config can be replaced"
+
+        with subtest("the backend starts and responds"):
+            server.wait_for_open_port(${toString backendPort})
+            # wait until succeeds, it just needs few seconds for migrations, but lets give it 50s max
+            server.wait_until_succeeds("curl --fail localhost:${toString backendPort}/api/v3/site", 50)
+
+        with subtest("the UI starts and responds"):
+            server.wait_for_unit("lemmy-ui.service")
+            server.wait_for_open_port(${toString uiPort})
+            server.succeed("curl --fail localhost:${toString uiPort}")
+
+        with subtest("Lemmy-UI responds through the ${webserver} reverse proxy"):
+            server.systemctl("start network-online.target")
+            server.wait_for_unit("network-online.target")
+            server.wait_for_unit("${webserver}.service")
+            server.wait_for_open_port(80)
+            body = server.execute("curl --fail --location ${lemmyNodeName}")[1]
+            assert "Lemmy" in body, f"String Lemmy not found in response for ${lemmyNodeName}: \n{body}"
+
+        with subtest("the server is exposed externally"):
+            client.systemctl("start network-online.target")
+            client.wait_for_unit("network-online.target")
+            client.succeed("curl -v --fail ${lemmyNodeName}")
+
+        with subtest("${webserver} correctly routes backend requests"):
+            # Make sure we are not hitting frontend
+            server.execute("systemctl stop lemmy-ui.service")
+
+            def assert_http_code(url, expected_http_code, extra_curl_args=""):
+                _, http_code = server.execute(f'curl --location --silent -o /dev/null {extra_curl_args} --fail --write-out "%{{http_code}}" {url}')
+                assert http_code == str(expected_http_code), f"expected http code {expected_http_code}, got {http_code}"
+
+            # ${webserver} responds with HTTP code 502 if it cannot handle the requested path
+            assert_http_code("${lemmyNodeName}/obviously-wrong-path/", 502)
+
+            assert_http_code("${lemmyNodeName}/static/js/client.js", 200)
+            assert_http_code("${lemmyNodeName}/api/v3/site", 200)
+
+            # A 404 confirms that the request goes to the backend
+            # No path can return 200 until after we upload an image to pict-rs
+            assert_http_code("${lemmyNodeName}/pictrs/", 404)
+
+            assert_http_code("${lemmyNodeName}/feeds/all.xml", 200)
+            assert_http_code("${lemmyNodeName}/nodeinfo/2.0.json", 200)
+
+            assert_http_code("${lemmyNodeName}/some-other-made-up-path/", 404, "-X POST")
+            assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/activity+json'")
+            assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\"'")
+      '';
     };
-  };
-
-  testScript = ''
-    server = ${lemmyNodeName}
-
-    with subtest("the merged config is secure"):
-        server.wait_for_unit("lemmy.service")
-        config_permissions = server.succeed("stat --format %A /run/lemmy/config.hjson").rstrip()
-        assert config_permissions == "-rw-------", f"merged config permissions {config_permissions} are insecure"
-        directory_permissions = server.succeed("stat --format %A /run/lemmy").rstrip()
-        assert directory_permissions[5] == directory_permissions[8] == "-", "merged config can be replaced"
-
-    with subtest("the backend starts and responds"):
-        server.wait_for_open_port(${toString backendPort})
-        # wait until succeeds, it just needs few seconds for migrations, but lets give it 50s max
-        server.wait_until_succeeds("curl --fail localhost:${toString backendPort}/api/v3/site", 50)
-
-    with subtest("the UI starts and responds"):
-        server.wait_for_unit("lemmy-ui.service")
-        server.wait_for_open_port(${toString uiPort})
-        server.succeed("curl --fail localhost:${toString uiPort}")
-
-    with subtest("Lemmy-UI responds through the caddy reverse proxy"):
-        server.systemctl("start network-online.target")
-        server.wait_for_unit("network-online.target")
-        server.wait_for_unit("caddy.service")
-        server.wait_for_open_port(80)
-        body = server.execute("curl --fail --location ${lemmyNodeName}")[1]
-        assert "Lemmy" in body, f"String Lemmy not found in response for ${lemmyNodeName}: \n{body}"
-
-    with subtest("the server is exposed externally"):
-        client.systemctl("start network-online.target")
-        client.wait_for_unit("network-online.target")
-        client.succeed("curl -v --fail ${lemmyNodeName}")
-
-    with subtest("caddy correctly routes backend requests"):
-        # Make sure we are not hitting frontend
-        server.execute("systemctl stop lemmy-ui.service")
-
-        def assert_http_code(url, expected_http_code, extra_curl_args=""):
-            _, http_code = server.execute(f'curl --location --silent -o /dev/null {extra_curl_args} --fail --write-out "%{{http_code}}" {url}')
-            assert http_code == str(expected_http_code), f"expected http code {expected_http_code}, got {http_code}"
-
-        # Caddy responds with HTTP code 502 if it cannot handle the requested path
-        assert_http_code("${lemmyNodeName}/obviously-wrong-path/", 502)
-
-        assert_http_code("${lemmyNodeName}/static/js/client.js", 200)
-        assert_http_code("${lemmyNodeName}/api/v3/site", 200)
-
-        # A 404 confirms that the request goes to the backend
-        # No path can return 200 until after we upload an image to pict-rs
-        assert_http_code("${lemmyNodeName}/pictrs/", 404)
-
-        assert_http_code("${lemmyNodeName}/feeds/all.xml", 200)
-        assert_http_code("${lemmyNodeName}/nodeinfo/2.0.json", 200)
-
-        assert_http_code("${lemmyNodeName}/some-other-made-up-path/", 404, "-X POST")
-        assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/activity+json'")
-        assert_http_code("${lemmyNodeName}/some-other-path", 404, "-H 'Accept: application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\"'")
-  '';
+in
+{
+  caddy = mkTest "caddy";
+  nginx = mkTest "nginx";
 }
