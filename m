From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixosTests.bifrost: load a plugin from buildPlugin
Date: Fri, 25 Dec 2026 16:22:13 +0000
Message-ID: <607281.patch.adb0e1ac0fd6@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/adb0e1ac0fd608668768fccee9cb19ce3947e915
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 nixos/tests/bifrost.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/bifrost.nix b/nixos/tests/bifrost.nix
index 72f4244cc5e7..e9f5783a4b95 100644
--- a/nixos/tests/bifrost.nix
+++ b/nixos/tests/bifrost.nix
@@ -8,6 +8,12 @@ let
     echo '{}' > $out/datasheet
     echo '{}' > $out/model-parameters
   '';
+
+  helloWorld = pkgs.bifrost.buildPlugin {
+    pname = "hello-world";
+    inherit (pkgs.bifrost) version;
+    src = "${pkgs.bifrost.src}/examples/plugins/hello-world";
+  };
 in
 {
   name = "bifrost";
@@ -20,6 +26,13 @@ in
         pricing_url = "http://127.0.0.1:${toString pricingPort}/datasheet";
         model_parameters_url = "http://127.0.0.1:${toString pricingPort}/model-parameters";
       };
+      settings.plugins = [
+        {
+          enabled = true;
+          name = "hello-world";
+          path = "${helloWorld}/lib/bifrost/hello-world.so";
+        }
+      ];
     };
 
     systemd.services.bifrost-pricing = {
@@ -41,6 +54,9 @@ in
     with subtest("serves the OpenAI-compatible API"):
         machine.succeed("curl -sSf http://127.0.0.1:8080/v1/models")
 
+    with subtest("runs the hooks of a plugin from buildPlugin"):
+        machine.succeed("curl -sSf -D - -o /dev/null http://127.0.0.1:8080/v1/models | grep -i '^x-hello-world-plugin: transport-post-hook-value'")
+
     with subtest("stays up past the pricing sync"):
         machine.sleep(duration=timedelta(seconds=15))
         machine.require_unit_state("bifrost.service", "active")
