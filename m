From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/networking: global networking enable/disable
Date: Wed, 19 Jun 2019 22:37:23 +0000
Message-ID: <63541.patch.66a9d2023902@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541/commits/66a9d20239023fc6390a3df347a845420ad12245
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be able to turn off all services which require a network.
Some of them had existing configuration options, but several core
modules did not, so it wasn't possible to turn networking off
completely.
---
 nixos/modules/config/networking.nix                 | 12 +++++++++++-
 nixos/modules/system/boot/networkd.nix              |  2 +-
 nixos/modules/system/boot/resolved.nix              |  2 +-
 nixos/modules/system/boot/timesyncd.nix             |  2 +-
 nixos/modules/tasks/network-interfaces-scripted.nix |  4 ++--
 nixos/modules/tasks/network-interfaces-systemd.nix  |  2 +-
 nixos/modules/tasks/network-interfaces.nix          |  2 +-
 7 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index e675a9ecd51a..84ef4a08fd45 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -25,6 +25,16 @@ in
 
   options = {
 
+    networking.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description =
+        ''
+          Whether to enable networking.  Disabling this option
+          also disables all services which require network access.
+        '';
+    };
+
     networking.hosts = lib.mkOption {
       type = types.attrsOf (types.listOf types.str);
       example = literalExample ''
@@ -150,7 +160,7 @@ in
     };
   };
 
-  config = {
+  config = mkIf cfg.enable {
 
     assertions = [{
       assertion = localhostMapped4;
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index f1aa9064bef4..cca8d905b37c 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -834,7 +834,7 @@ in
 
   };
 
-  config = mkIf config.systemd.network.enable {
+  config = mkIf (config.networking.enable && config.systemd.network.enable) {
 
     systemd.additionalUpstreamSystemUnits = [
       "systemd-networkd.service" "systemd-networkd-wait-online.service"
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 3ea96f8e4645..9e4f5255cbba 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -128,7 +128,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (config.networking.enable && cfg.enable) {
 
     assertions = [
       { assertion = !config.networking.useHostResolvConf;
diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index 8282cdd6f3aa..98385549f47e 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -23,7 +23,7 @@ with lib;
     };
   };
 
-  config = mkIf config.services.timesyncd.enable {
+  config = mkIf (config.networking.enable && config.services.timesyncd.enable) {
 
     systemd.additionalUpstreamSystemUnits = [ "systemd-timesyncd.service" ];
 
diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 2b8a7944dc36..bd5e872b3ffc 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -513,11 +513,11 @@ let
 in
 
 {
-  config = mkMerge [
+  config = mkIf cfg.enable (mkMerge [
     bondWarnings
     (mkIf (!cfg.useNetworkd) normalConfig)
     { # Ensure slave interfaces are brought up
       networking.interfaces = genAttrs slaves (i: {});
     }
-  ];
+  ]);
 }
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 857aaf1e6e30..6db01da1c511 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -24,7 +24,7 @@ in
 
 {
 
-  config = mkIf cfg.useNetworkd {
+  config = mkIf (cfg.enable && cfg.useNetworkd) {
 
     assertions = [ {
       assertion = cfg.defaultGatewayWindowSize == null;
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 2149fdbe02d0..9acaf91c548a 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -920,7 +920,7 @@ in
 
   ###### implementation
 
-  config = {
+  config = mkIf cfg.enable {
 
     warnings = concatMap (i: i.warnings) interfaces;
 
