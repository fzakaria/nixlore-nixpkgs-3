From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/step-ca: remove h2o test
Date: Wed, 23 Dec 2026 11:39:46 +0000
Message-ID: <606373.patch.c7507b471137@nixpkgs.nixlore.dev>
In-Reply-To: <606373@nixpkgs.nixlore.dev>
References: <606373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606373/commits/c7507b47113714e1e5bb7bcd8951039ab2431a53
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variant also just tests our ACME module, like the nginx test.
H2O uses io_uring, which doesn't work in the nix sandbox when using nspawn containers.
It would require an extra build of h2o without io_uring.
I tried making this work in nspawn containers, but it was very racy so
it's easier to just remove it.
---
 nixos/tests/step-ca/acme.nix | 38 ------------------------------------
 1 file changed, 38 deletions(-)

diff --git a/nixos/tests/step-ca/acme.nix b/nixos/tests/step-ca/acme.nix
index f24f62aeb400..12727a304d9c 100644
--- a/nixos/tests/step-ca/acme.nix
+++ b/nixos/tests/step-ca/acme.nix
@@ -83,40 +83,6 @@ in
         };
       };
 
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
-        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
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
     catester =
       { config, pkgs, ... }:
       {
@@ -138,9 +104,5 @@ in
       # It’s hard to know when Caddy has finished the ACME dance with
       # step-ca, so we keep trying cURL until success.
       catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
-
-      caclienth2o.wait_for_unit("acme-caclienth2o.service")
-      caclienth2o.wait_for_unit("h2o.service")
-      catester.wait_until_succeeds("curl https://caclienth2o/ | grep \"Welcome to H2O!\"")
     '';
 }
