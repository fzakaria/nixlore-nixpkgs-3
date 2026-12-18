From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests/edumeet: init
Date: Fri, 18 Dec 2026 12:17:06 +0000
Message-ID: <604189.patch.40ecc21aa88a@nixpkgs.nixlore.dev>
In-Reply-To: <604189@nixpkgs.nixlore.dev>
References: <604189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604189/commits/40ecc21aa88aac8656c2c2508a68ff9c7577a142
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Hydrogen (high)
---
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/edumeet.nix                    | 164 +++++++++++++++++++++
 pkgs/by-name/ed/edumeet-client/package.nix |   4 +
 3 files changed, 169 insertions(+)
 create mode 100644 nixos/tests/edumeet.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..5144eb4907e7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -606,6 +606,7 @@ in
   ec2-image = runTest ./ec2-image.nix;
   ec2-nixops = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-nixops or { };
   echoip = runTest ./echoip.nix;
+  edumeet = runTest ./edumeet.nix;
   ejabberd = runTest ./xmpp/ejabberd.nix;
   elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
   elk-zone = runTest ./web-apps/elk.nix;
diff --git a/nixos/tests/edumeet.nix b/nixos/tests/edumeet.nix
new file mode 100644
index 000000000000..7f2e3cd793a1
--- /dev/null
+++ b/nixos/tests/edumeet.nix
@@ -0,0 +1,164 @@
+{ lib, pkgs, ... }:
+
+let
+  mediaMinPort = 40000;
+  mediaMaxPort = 40009;
+  mediaPorts = lib.range mediaMinPort mediaMaxPort;
+
+  testTls =
+    pkgs.runCommand "edumeet-test-tls"
+      {
+        nativeBuildInputs = [ pkgs.openssl ];
+      }
+      ''
+        mkdir -p "$out"
+        openssl req -x509 -newkey rsa:2048 -nodes -days 30 \
+          -keyout "$out/key.pem" \
+          -out "$out/cert.pem" \
+          -subj "/CN=server" \
+          -addext "subjectAltName=DNS:server,DNS:localhost,IP:127.0.0.1"
+      '';
+in
+{
+  name = "edumeet";
+
+  nodes = {
+    server =
+      { pkgs, ... }:
+      {
+        services.edumeet = {
+          enable = true;
+          hostName = "server";
+          managementServer.enable = true;
+        };
+
+        networking.firewall.allowedTCPPorts = [
+          80
+          443
+        ];
+
+        services.nginx.virtualHosts.server = {
+          addSSL = true;
+          sslCertificate = "${testTls}/cert.pem";
+          sslCertificateKey = "${testTls}/key.pem";
+        };
+      };
+
+    client = {
+      environment.systemPackages = [ pkgs.nodejs ];
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("edumeet-setup.service")
+    server.wait_for_unit("postgresql.service")
+    server.wait_for_unit("edumeet-media-node.service")
+    server.wait_for_unit("edumeet-management-server.service")
+    server.wait_for_unit("edumeet-room-server.service")
+    server.wait_for_unit("nginx.service")
+
+    server.wait_for_open_port(3000)
+    server.wait_for_open_port(3030)
+    server.wait_for_open_port(8443)
+    server.wait_for_open_port(443)
+
+    client.wait_for_unit("network.target")
+
+    # Verify client UI HTML and dynamically generated config.js
+    index_html = client.succeed("curl -fsSk https://server/")
+    assert "edumeet" in index_html.lower()
+
+    client_config = client.succeed("curl -fsSk https://server/config/config.js")
+    assert '"loginEnabled":true' in client_config
+    assert (
+        '"managementUrl":"https://server/mgmt"' in client_config
+        or '"managementUrl":"https://localhost:8443/mgmt"' in client_config
+    )
+
+    # Verify full room-server Socket.IO connect + roomReady notification through nginx
+    # (exercises room-server -> management-server auth and media-node router setup)
+    room_ready = client.succeed(
+        "NODE_TLS_REJECT_UNAUTHORIZED=0 node -e '"
+        "const ws = new WebSocket(\"wss://server/socket.io/?EIO=4&transport=websocket&peerId=testpeer&roomId=testroom&tenantFqdn=server&reconnectKey=testkey\");"
+        "ws.onmessage = (e) => {"
+        "  const msg = String(e.data);"
+        "  if (msg.startsWith(\"0\")) ws.send(\"40\");"
+        "  if (msg.includes(\"roomReady\")) { console.log(msg); ws.close(); process.exit(0); }"
+        "};"
+        "ws.onclose = (e) => { if (e.code !== 1000) process.exit(1); };"
+        "ws.onerror = (e) => { console.error(e); process.exit(1); };"
+        "setTimeout(() => process.exit(1), 15000);"
+        "'"
+    )
+    assert "roomReady" in room_ready
+
+    # Verify management server Feathers API/static endpoint through nginx
+    mgmt_status = client.succeed(
+        "curl -sSk -o /dev/null -w '%{http_code}' https://server/mgmt/tenants"
+    ).strip()
+    assert mgmt_status in ("200", "401", "403"), f"unexpected /mgmt/tenants status: {mgmt_status}"
+
+    # Verify PostgreSQL migrations ran cleanly
+    server.succeed(
+        "su - postgres -c \"psql -d edumeet -tAc 'SELECT count(*) FROM knex_migrations'\" | grep -qE '^[1-9][0-9]*$'"
+    )
+  '';
+
+  # Debug interactively with:
+  # - nix-build -A nixosTests.edumeet.driverInteractive
+  # - ./result/bin/nixos-test-driver
+  # - start_all() # or run_tests()
+  # Then open https://localhost:8443 in a browser on the host.
+  interactive.sshBackdoor.enable = true;
+
+  interactive.nodes.server = {
+    services.nginx.virtualHosts.server.serverAliases = [ "localhost" ];
+
+    services.edumeet = {
+      openFirewall = true;
+      client.settings = {
+        productionPort = 8443;
+        managementUrl = "https://localhost:8443/mgmt";
+      };
+      managementServer.settings.origins = lib.mkForce [
+        "https://server"
+        "https://localhost:8443"
+      ];
+      mediaNode = {
+        ip = "0.0.0.0";
+        announcedIp = "127.0.0.1";
+        rtcMinPort = mediaMinPort;
+        rtcMaxPort = mediaMaxPort;
+      };
+    };
+
+    virtualisation.forwardPorts = [
+      {
+        from = "host";
+        host.port = 8443;
+        guest.port = 443;
+      }
+      {
+        from = "host";
+        host.port = 8080;
+        guest.port = 80;
+      }
+    ]
+    ++ lib.concatMap (p: [
+      {
+        from = "host";
+        proto = "udp";
+        host.port = p;
+        guest.port = p;
+      }
+      {
+        from = "host";
+        proto = "tcp";
+        host.port = p;
+        guest.port = p;
+      }
+    ]) mediaPorts;
+  };
+}
diff --git a/pkgs/by-name/ed/edumeet-client/package.nix b/pkgs/by-name/ed/edumeet-client/package.nix
index 783404a37493..6cdbae7d17d5 100644
--- a/pkgs/by-name/ed/edumeet-client/package.nix
+++ b/pkgs/by-name/ed/edumeet-client/package.nix
@@ -5,6 +5,7 @@
   replaceVars,
   nodejs,
   yarn-berry_4,
+  nixosTests,
 }:
 
 let
@@ -74,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
       command = [ ./update.py ];
       supportedFeatures = [ "commit" ];
     };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    tests.edumeet = nixosTests.edumeet;
   };
 
   meta = {
