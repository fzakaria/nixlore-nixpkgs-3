From: "Ned" <wned@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sabnzbd: skip config conversion 5 for generated read-only configs
Date: Tue, 22 Dec 2026 23:19:48 +0000
Message-ID: <606200.patch.b790b2ebac42@nixpkgs.nixlore.dev>
In-Reply-To: <606200@nixpkgs.nixlore.dev>
References: <606200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606200/commits/b790b2ebac42f9a4910c2a8a7026c1200ce8d592
X-GitHub-Login: edwardhorsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI gpt-6.2-sol)
---
 .../modules/services/networking/sabnzbd/default.nix  | 12 +++++++++++-
 nixos/tests/sabnzbd-module.nix                       | 11 +++++++++--
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index 3775ba680758..a387886abf3c 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -163,7 +163,17 @@ in
           freeformType = (configObjIni { }).type;
           config = {
             misc = {
-              config_conversion_version = mkOptionDefault 4;
+              # we skip conversion 5 to avoid resetting pipelining_requests on every start
+              config_conversion_version = mkOptionDefault (
+                if
+                  cfg.configFile == null
+                  && !cfg.allowConfigWrite
+                  && lib.versionAtLeast (lib.getVersion cfg.package) "5.0"
+                then
+                  5
+                else
+                  4
+              );
               # config_lock = 1 turns the alert that the config is read-only from an error
               # into a warning. But the warnings still come, and additionally read access
               # to the config from the web ui is blocked as well, so better keep it at 0
diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index 4398c5401832..6d91e985c9e2 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -51,6 +51,7 @@ let
           [[ $(curl $servers_url | jq .config.servers[0].required) == 1 ]]
           [[ $(curl $servers_url | jq .config.servers[0].optional) == 1 ]]
           [[ $(curl $servers_url | jq .config.servers[0].priority) == 5 ]]
+          [[ $(curl "$servers_url" | jq .config.servers[0].pipelining_requests) == "$1" ]]
         '')
       ];
 
@@ -68,6 +69,11 @@ in
     { ... }:
     {
       imports = [ common-config ];
+      services.sabnzbd = {
+        configFile = null;
+        allowConfigWrite = false;
+        settings.servers."example.com".pipelining_requests = 2;
+      };
     };
   nodes.with_writeable_config =
     { ... }:
@@ -109,6 +115,7 @@ in
     { pkgs, ... }:
     {
       config = {
+        nixpkgs.config.allowUnfreePackages = [ "unrar" ];
         services.sabnzbd = {
           enable = true;
           settings = {
@@ -135,8 +142,8 @@ in
     wait_for_up(with_raw_config_file)
     wait_for_up(with_secret_values)
 
-    machine.succeed("do_test")
-    with_writeable_config.succeed("do_test")
+    machine.succeed("do_test 2")
+    with_writeable_config.succeed("do_test 1")
     with_raw_config_file.succeed("do_test_2")
     with_secret_values.succeed("grep dummyapikey /var/lib/sabnzbd/sabnzbd.ini")
     with_secret_values.succeed("grep dummynzbkey /var/lib/sabnzbd/sabnzbd.ini")
