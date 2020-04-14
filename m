From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/acme: Add regression test for #81842
Date: Tue, 14 Apr 2020 13:10:08 +0000
Message-ID: <85223.patch.60247e8560c2@nixpkgs.nixlore.dev>
In-Reply-To: <85223@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223/commits/60247e8560c22695cd21addd92ffe16d75fc7401
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/acme-issue-81842.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 nixos/tests/acme-issue-81842.nix

diff --git a/nixos/tests/acme-issue-81842.nix b/nixos/tests/acme-issue-81842.nix
new file mode 100644
index 000000000000..be8436009382
--- /dev/null
+++ b/nixos/tests/acme-issue-81842.nix
@@ -0,0 +1,61 @@
+# When nginx depends on a service that is slow to start up, requesting
+# certificates fail.  Reproducer for
+# https://github.com/NixOS/nixpkgs/issues/81842
+import ./make-test-python.nix {
+  name = "acme-issue-81842";
+  nodes = {
+    letsencrypt = { nodes, lib, ... }: {
+      imports = [ ./common/letsencrypt ];
+      # TODO: Move out to common ?
+    };
+    webserver = { nodes, config, pkgs, lib, ... }: {
+      imports = [ ./common/letsencrypt/common.nix ];
+
+      # TODO move to common?
+      security.acme.server = "https://acme-v02.api.letsencrypt.org/dir";
+
+      systemd.services.my-slow-service = {
+        wantedBy = [ "multi-user.target" "nginx.service" ];
+        before = [ "nginx.service" ];
+        preStart = "sleep 5";
+        script = "${pkgs.python3}/bin/python -m http.server";
+      };
+
+      # Probe to measure that acme-a.example.com.service fired
+      systemd.targets."acme-finished-a.example.com" = {
+        after = [ "acme-a.example.com.service" ];
+        wantedBy = [ "acme-a.example.com.service" ];
+      };
+
+      # TODO: Move to pebble dns server. get rid of the resolver.nix hacks
+      networking.extraHosts = ''
+        ${config.networking.primaryIPAddress} a.example.com
+      '';
+
+
+      networking.firewall.allowedTCPPorts = [ 80 443 ];
+
+      services.nginx = {
+        enable = true;
+        virtualHosts."a.example.com" = {
+          forceSSL = true;
+          enableACME = true;
+          locations."/".proxyPass = "http://localhost:8000";
+        };
+      };
+    };
+    client = { nodes, ... }: { imports = [ ./common/letsencrypt/common.nix ]; };
+  };
+  testScript = { nodes, ... }:
+    ''
+      letsencrypt.wait_for_unit("default.target")
+      letsencrypt.wait_for_unit("pebble.service")
+      client.wait_for_unit("default.target")
+      client.succeed("curl https://acme-v02.api.letsencrypt.org:15000/roots/0 > /tmp/ca.crt")
+      client.succeed(
+          "curl https://acme-v02.api.letsencrypt.org:15000/intermediate-keys/0 >> /tmp/ca.crt"
+      )
+      webserver.wait_for_unit("acme-finished-a.example.com.target")
+      client.succeed("curl --cacert /tmp/ca.crt https://a.example.com/")
+    '';
+}
