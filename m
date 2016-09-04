From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus service: rename values to match prometheus 1.0 naming.
Date: Sun, 04 Sep 2016 19:04:46 +0000
Message-ID: <18298.patch.d4599165010f@nixpkgs.nixlore.dev>
In-Reply-To: <18298@nixpkgs.nixlore.dev>
References: <18298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18298/commits/d4599165010f1541219cf32278e21a18ef8db8f7
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus.nix b/nixos/modules/services/monitoring/prometheus.nix
index 50cfff19ade3..31979d2660cc 100644
--- a/nixos/modules/services/monitoring/prometheus.nix
+++ b/nixos/modules/services/monitoring/prometheus.nix
@@ -152,8 +152,8 @@ let
           List of file service discovery configurations.
         '';
       };
-      target_groups = mkOption {
-        type = types.listOf promTypes.target_group;
+      static_configs = mkOption {
+        type = types.listOf promTypes.static_config;
         default = [];
         apply = x: map _filter x;
         description = ''
@@ -171,7 +171,7 @@ let
     };
   };
 
-  promTypes.target_group = types.submodule {
+  promTypes.static_config = types.submodule {
     options = {
       targets = mkOption {
         type = types.listOf types.str;
@@ -251,7 +251,7 @@ let
 
   promTypes.file_sd_config = types.submodule {
     options = {
-      names = mkOption {
+      files = mkOption {
         type = types.listOf types.str;
         description = ''
           Patterns for files from which target groups are extracted. Refer
