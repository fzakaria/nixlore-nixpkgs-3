From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/step-ca: rename to step-ca/acme.nix
Date: Wed, 23 Dec 2026 11:39:44 +0000
Message-ID: <606373.patch.a7975389f44b@nixpkgs.nixlore.dev>
In-Reply-To: <606373@nixpkgs.nixlore.dev>
References: <606373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606373/commits/a7975389f44b6e3120c3c7cfbd801bb2a72a60c2
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix    |   2 +-
 nixos/tests/step-ca.nix      | 152 -----------------------------------
 nixos/tests/step-ca/acme.nix | 152 +++++++++++++++++++++++++++++++++++
 3 files changed, 153 insertions(+), 153 deletions(-)
 delete mode 100644 nixos/tests/step-ca.nix
 create mode 100644 nixos/tests/step-ca/acme.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e9e7326ce558..3afa71232645 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1768,7 +1768,7 @@ in
   startx = import ./startx.nix { inherit pkgs runTest; };
   stash = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stash.nix { };
   static-web-server = runTest ./web-servers/static-web-server.nix;
-  step-ca = runTest ./step-ca.nix;
+  step-ca = runTest ./step-ca/acme.nix;
   steve = runTest ./steve;
   stirling-pdf = runTest ./stirling-pdf.nix;
   stirling-pdf-desktop = runTest ./stirling-pdf-desktop.nix;
diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
deleted file mode 100644
index 381340fa1ae1..000000000000
--- a/nixos/tests/step-ca.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{ pkgs, ... }:
-let
-  test-certificates = pkgs.runCommandLocal "test-certificates" { } ''
-    mkdir -p $out
-    echo insecure-root-password > $out/root-password-file
-    echo insecure-intermediate-password > $out/intermediate-password-file
-    ${pkgs.step-cli}/bin/step certificate create "Example Root CA" $out/root_ca.crt $out/root_ca.key --password-file=$out/root-password-file --profile root-ca
-    ${pkgs.step-cli}/bin/step certificate create "Example Intermediate CA 1" $out/intermediate_ca.crt $out/intermediate_ca.key --password-file=$out/intermediate-password-file --ca-password-file=$out/root-password-file --profile intermediate-ca --ca $out/root_ca.crt --ca-key $out/root_ca.key
-  '';
-in
-{
-  name = "step-ca";
-  nodes = {
-    caserver =
-      { config, pkgs, ... }:
-      {
-        environment.etc.password-file.source = "${test-certificates}/intermediate-password-file";
-        services.step-ca = {
-          enable = true;
-          address = "[::]";
-          port = 8443;
-          openFirewall = true;
-          intermediatePasswordFile = "/etc/${config.environment.etc.password-file.target}";
-          settings = {
-            dnsNames = [ "caserver" ];
-            root = "${test-certificates}/root_ca.crt";
-            crt = "${test-certificates}/intermediate_ca.crt";
-            key = "${test-certificates}/intermediate_ca.key";
-            db = {
-              type = "badger";
-              dataSource = "/var/lib/step-ca/db";
-            };
-            authority = {
-              provisioners = [
-                {
-                  type = "ACME";
-                  name = "acme";
-                }
-              ];
-            };
-          };
-        };
-      };
-
-    caclient =
-      { config, pkgs, ... }:
-      {
-        security.acme.defaults.server = "https://caserver:8443/acme/acme/directory";
-        security.acme.defaults.email = "root@example.org";
-        security.acme.acceptTerms = true;
-
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
-
-        networking.firewall.allowedTCPPorts = [
-          80
-          443
-        ];
-
-        services.nginx = {
-          enable = true;
-          virtualHosts = {
-            "caclient" = {
-              forceSSL = true;
-              enableACME = true;
-            };
-          };
-        };
-      };
-
-    caclientcaddy =
-      { config, pkgs, ... }:
-      {
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
-
-        networking.firewall.allowedTCPPorts = [
-          80
-          443
-        ];
-
-        services.caddy = {
-          enable = true;
-          virtualHosts."caclientcaddy".extraConfig = ''
-            respond "Welcome to Caddy!"
-
-            tls caddy@example.org {
-              ca https://caserver:8443/acme/acme/directory
-            }
-          '';
-        };
-      };
-
-    caclienth2o =
-      { config, pkgs, ... }:
-      {
-        security.acme = {
-          acceptTerms = true;
-          defaults = {
-            server = "https://caserver:8443/acme/acme/directory";
-            email = "root@example.org";
-          };
-        };
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
-
-        networking.firewall.allowedTCPPorts = [
-          80
-          443
-        ];
-
-        services.h2o = {
-          enable = true;
-          hosts."caclienth2o" = {
-            tls.policy = "force";
-            acme.enable = true;
-            settings = {
-              paths."/" = {
-                "file.file" = "${pkgs.writeTextFile {
-                  name = "h2o_welcome.txt";
-                  text = "Welcome to H2O!";
-                }}";
-              };
-            };
-          };
-        };
-      };
-
-    catester =
-      { config, pkgs, ... }:
-      {
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
-      };
-  };
-
-  testScript = # python
-    ''
-      catester.start()
-      caserver.wait_for_unit("step-ca.service")
-      caserver.wait_until_succeeds("journalctl -o cat -u step-ca.service | grep '${pkgs.step-ca.version}'")
-
-      caclient.wait_for_unit("acme-caclient.service")
-      # The order is run asynchonously, keep trying.
-      catester.wait_until_succeeds("curl https://caclient/ | grep \"Welcome to nginx!\"")
-
-      caclientcaddy.wait_for_unit("caddy.service")
-      # It’s hard to know when Caddy has finished the ACME dance with
-      # step-ca, so we keep trying cURL until success.
-      catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
-
-      caclienth2o.wait_for_unit("acme-caclienth2o.service")
-      caclienth2o.wait_for_unit("h2o.service")
-      catester.wait_until_succeeds("curl https://caclienth2o/ | grep \"Welcome to H2O!\"")
-    '';
-}
diff --git a/nixos/tests/step-ca/acme.nix b/nixos/tests/step-ca/acme.nix
new file mode 100644
index 000000000000..381340fa1ae1
--- /dev/null
+++ b/nixos/tests/step-ca/acme.nix
@@ -0,0 +1,152 @@
+{ pkgs, ... }:
+let
+  test-certificates = pkgs.runCommandLocal "test-certificates" { } ''
+    mkdir -p $out
+    echo insecure-root-password > $out/root-password-file
+    echo insecure-intermediate-password > $out/intermediate-password-file
+    ${pkgs.step-cli}/bin/step certificate create "Example Root CA" $out/root_ca.crt $out/root_ca.key --password-file=$out/root-password-file --profile root-ca
+    ${pkgs.step-cli}/bin/step certificate create "Example Intermediate CA 1" $out/intermediate_ca.crt $out/intermediate_ca.key --password-file=$out/intermediate-password-file --ca-password-file=$out/root-password-file --profile intermediate-ca --ca $out/root_ca.crt --ca-key $out/root_ca.key
+  '';
+in
+{
+  name = "step-ca";
+  nodes = {
+    caserver =
+      { config, pkgs, ... }:
+      {
+        environment.etc.password-file.source = "${test-certificates}/intermediate-password-file";
+        services.step-ca = {
+          enable = true;
+          address = "[::]";
+          port = 8443;
+          openFirewall = true;
+          intermediatePasswordFile = "/etc/${config.environment.etc.password-file.target}";
+          settings = {
+            dnsNames = [ "caserver" ];
+            root = "${test-certificates}/root_ca.crt";
+            crt = "${test-certificates}/intermediate_ca.crt";
+            key = "${test-certificates}/intermediate_ca.key";
+            db = {
+              type = "badger";
+              dataSource = "/var/lib/step-ca/db";
+            };
+            authority = {
+              provisioners = [
+                {
+                  type = "ACME";
+                  name = "acme";
+                }
+              ];
+            };
+          };
+        };
+      };
+
+    caclient =
+      { config, pkgs, ... }:
+      {
+        security.acme.defaults.server = "https://caserver:8443/acme/acme/directory";
+        security.acme.defaults.email = "root@example.org";
+        security.acme.acceptTerms = true;
+
+        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+
+        networking.firewall.allowedTCPPorts = [
+          80
+          443
+        ];
+
+        services.nginx = {
+          enable = true;
+          virtualHosts = {
+            "caclient" = {
+              forceSSL = true;
+              enableACME = true;
+            };
+          };
+        };
+      };
+
+    caclientcaddy =
+      { config, pkgs, ... }:
+      {
+        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+
+        networking.firewall.allowedTCPPorts = [
+          80
+          443
+        ];
+
+        services.caddy = {
+          enable = true;
+          virtualHosts."caclientcaddy".extraConfig = ''
+            respond "Welcome to Caddy!"
+
+            tls caddy@example.org {
+              ca https://caserver:8443/acme/acme/directory
+            }
+          '';
+        };
+      };
+
+    caclienth2o =
+      { config, pkgs, ... }:
+      {
+        security.acme = {
+          acceptTerms = true;
+          defaults = {
+            server = "https://caserver:8443/acme/acme/directory";
+            email = "root@example.org";
+          };
+        };
+        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+
+        networking.firewall.allowedTCPPorts = [
+          80
+          443
+        ];
+
+        services.h2o = {
+          enable = true;
+          hosts."caclienth2o" = {
+            tls.policy = "force";
+            acme.enable = true;
+            settings = {
+              paths."/" = {
+                "file.file" = "${pkgs.writeTextFile {
+                  name = "h2o_welcome.txt";
+                  text = "Welcome to H2O!";
+                }}";
+              };
+            };
+          };
+        };
+      };
+
+    catester =
+      { config, pkgs, ... }:
+      {
+        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+      };
+  };
+
+  testScript = # python
+    ''
+      catester.start()
+      caserver.wait_for_unit("step-ca.service")
+      caserver.wait_until_succeeds("journalctl -o cat -u step-ca.service | grep '${pkgs.step-ca.version}'")
+
+      caclient.wait_for_unit("acme-caclient.service")
+      # The order is run asynchonously, keep trying.
+      catester.wait_until_succeeds("curl https://caclient/ | grep \"Welcome to nginx!\"")
+
+      caclientcaddy.wait_for_unit("caddy.service")
+      # It’s hard to know when Caddy has finished the ACME dance with
+      # step-ca, so we keep trying cURL until success.
+      catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
+
+      caclienth2o.wait_for_unit("acme-caclienth2o.service")
+      caclienth2o.wait_for_unit("h2o.service")
+      catester.wait_until_succeeds("curl https://caclienth2o/ | grep \"Welcome to H2O!\"")
+    '';
+}
