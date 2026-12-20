From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-lovelace-modules: migrate passthru.entrypoint to passthru.entrypoints
Date: Sun, 20 Dec 2026 06:28:22 +0000
Message-ID: <604952.patch.4064a599b21b@nixpkgs.nixlore.dev>
In-Reply-To: <604952@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952/commits/4064a599b21ba5b2cdc5e1ef566f9ef217dd896e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/custom-sidebar/package.nix          | 2 +-
 .../custom-lovelace-modules/horizon-card/package.nix            | 2 +-
 .../custom-lovelace-modules/lg-webos-remote-control/package.nix | 2 +-
 .../custom-lovelace-modules/light-entity-card/package.nix       | 2 +-
 .../custom-lovelace-modules/material-you-utilities/package.nix  | 2 +-
 .../custom-lovelace-modules/mini-graph-card/package.nix         | 2 +-
 .../custom-lovelace-modules/mini-media-player/package.nix       | 2 +-
 .../custom-lovelace-modules/navbar-card/package.nix             | 2 +-
 .../custom-lovelace-modules/plotly-chart-card/package.nix       | 2 +-
 .../custom-lovelace-modules/scheduler-card/package.nix          | 2 +-
 .../custom-lovelace-modules/sonos-card/package.nix              | 2 +-
 .../custom-lovelace-modules/toothbrush-card/package.nix         | 2 +-
 .../custom-lovelace-modules/trash-card/package.nix              | 2 +-
 .../custom-lovelace-modules/universal-remote-card/package.nix   | 2 +-
 .../custom-lovelace-modules/vacuum-card/package.nix             | 2 +-
 .../custom-lovelace-modules/valetudo-icons/package.nix          | 2 +-
 .../custom-lovelace-modules/valetudo-map-card/package.nix       | 2 +-
 .../custom-lovelace-modules/weather-forecast-card/package.nix   | 2 +-
 .../custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix  | 2 +-
 .../custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix  | 2 +-
 20 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
index 4d300d4a76f4..6a72e3842e8d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "custom-sidebar-yaml.js";
+  passthru.entrypoints = [ "custom-sidebar-yaml.js" ];
 
   meta = {
     description = "Custom plugin that allows you to personalise the Home Assistant's sidebar per user or device basis";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index 34e1580e2caa..76a455fb9de4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -56,7 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "lovelace-horizon-card.js";
+  passthru.entrypoints = [ "lovelace-horizon-card.js" ];
 
   meta = {
     description = "Sun Card successor: Visualize the position of the Sun over the horizon";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
index 53cb0cc9d138..99fbf41ea261 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "lg-remote-control.js";
+  passthru.entrypoints = [ "lg-remote-control.js" ];
 
   meta = {
     description = "Remote Control for LG TV WebOS";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
index 9bf1f5470e89..16c113336903 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "light-entity-card.js";
+  passthru.entrypoints = [ "light-entity-card.js" ];
 
   meta = {
     description = "Control any light or switch entity";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
index 52cec1c17e4d..ef3244015bfd 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "material-you-utilities.min.js";
+  passthru.entrypoints = [ "material-you-utilities.min.js" ];
 
   meta = {
     description = "Material Design 3 color theme generation and Home Assistant component modification";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
index 32a138e52441..5adcad31a29c 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "mini-graph-card-bundle.js";
+  passthru.entrypoints = [ "mini-graph-card-bundle.js" ];
 
   meta = {
     changelog = "https://github.com/kalkih/mini-graph-card/releases/tag/v${version}";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
index 661fa0d751b9..f86281f81601 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "mini-media-player-bundle.js";
+  passthru.entrypoints = [ "mini-media-player-bundle.js" ];
 
   meta = {
     changelog = "https://github.com/kalkih/mini-media-player/releases/tag/v${version}";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index 7e428c9e7873..da5434562961 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    entrypoint = "navbar-card.js";
+    entrypoints = [ "navbar-card.js" ];
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
index 64eb8bb701be..0c0c25c9d3e0 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "plotly-graph-card.js";
+  passthru.entrypoints = [ "plotly-graph-card.js" ];
 
   meta = {
     description = "Highly customisable Lovelace card to plot interactive graphs. Brings scrolling, zooming, and much more";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
index 9abc145a26f8..590dc7156ce4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
@@ -34,7 +34,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "scheduler-card.js";
+  passthru.entrypoints = [ "scheduler-card.js" ];
 
   meta = with lib; {
     description = "HA Lovelace card for control of scheduler entities";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index faea70207fef..9236357bf07a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -31,7 +31,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "custom-sonos-card.js";
+  passthru.entrypoints = [ "custom-sonos-card.js" ];
 
   meta = {
     changelog = "https://github.com/punxaphil/custom-sonos-card/releases/tag/${src.tag}";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index d8d52a06b68b..5b0260634ccc 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -32,7 +32,7 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "toothbrush-card.js";
+  passthru.entrypoints = [ "toothbrush-card.js" ];
 
   meta = {
     changelog = "https://github.com/mtheli/toothbrush-card/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
index 65fda2f903c5..1e99b4a8b60d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "trashcard.js";
+  passthru.entrypoints = [ "trashcard.js" ];
 
   meta = {
     description = "Custom Home Assistant card that displays your current and upcoming trash collection schedule.";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
index 5ac7e6bd55b3..c614f30a9547 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "universal-remote-card.min.js";
+  passthru.entrypoints = [ "universal-remote-card.min.js" ];
 
   meta = {
     description = "Completely customizable universal remote card for Home Assistant. Supports multiple platforms out of the box";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
index f7491fba483d..2f0229b9d5c8 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "vacuum-card.js";
+  passthru.entrypoints = [ "vacuum-card.js" ];
 
   meta = {
     description = "Vacuum cleaner card for Home Assistant Lovelace UI";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix
index 9eb783188a92..85643ee52842 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix
@@ -20,5 +20,5 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "valetudo-icons.js";
+  passthru.entrypoints = [ "valetudo-icons.js" ];
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix
index e8fe72b7be89..c312b90020cd 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix
@@ -28,7 +28,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "valetudo-map-card.js";
+  passthru.entrypoints = [ "valetudo-map-card.js" ];
 
   meta = {
     description = "Display the map from a valetudo-enabled robot in a home assistant dashboard card";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix
index d2227df94573..207359a2d16a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "weather-forecast-card.js";
+  passthru.entrypoints = [ "weather-forecast-card.js" ];
 
   meta = {
     description = "Slightly improved weather forecast card for Home Assistant";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
index dc368cdb291e..5510db941c9c 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
@@ -34,7 +34,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "xiaomi-vacuum-map-card.js";
+  passthru.entrypoints = [ "xiaomi-vacuum-map-card.js" ];
 
   meta = {
     description = "Interactive map card for map-based vacuums in Home Assistant";
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
index 400e828c8279..dbc24137a87e 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontFixup = true;
 
-  passthru.entrypoint = "zigbee2mqtt-networkmap.js";
+  passthru.entrypoints = [ "zigbee2mqtt-networkmap.js" ];
   passthru.updateScript = nix-update-script { };
 
   meta = {
