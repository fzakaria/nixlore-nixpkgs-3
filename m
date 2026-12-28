From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/66] home-assistant: 2026.12.3 -> 2026.12.4
Date: Mon, 28 Dec 2026 20:14:47 +0000
Message-ID: <608646.patch.0d475596b248@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/0d475596b24832e54e0250a614e84d482e285dfa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201447.bUMLqJEzpHYMYoGGv6Y-zazYOMl2ZRis-QXvIw563no@z>

Diff: https://github.com/home-assistant/core/compare/2026.12.3...2026.12.4

Changelog: https://github.com/home-assistant/core/releases/tag/2026.12.4
---
 .../home-assistant/component-packages.nix      |  2 +-
 pkgs/servers/home-assistant/default.nix        |  6 +++---
 .../pytest-homeassistant/default.nix           | 18 +++++++-----------
 3 files changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 5316051e62b7..160b8d19bf21 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.12.3";
+  version = "2026.12.4";
   components = {
     "3_day_blinds" =
       ps: with ps; [
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 6339c131e3ab..f926c59f8b18 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -141,7 +141,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.12.3";
+  hassVersion = "2026.12.4";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -162,13 +162,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-bN6IqmuDYQYDuakDWbRDWwTsnH/lABxiIIBzX/gqA/g=";
+    hash = "sha256-du+1CrrxjmCzTdMSr3AcJAVPRoux8D7VrATERNGmRz8=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-SivhGICvg69rWqTQXxGlklxVL19WXlwhK1zYocUCFV0=";
+    hash = "sha256-btM2MDV+EcVBZA1n84Y2MMWQ7VC1DNlqmaC0PfTl9DU=";
   };
 
   build-system = with python3Packages; [
diff --git a/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix b/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix
index 84aded3b8705..c04c91d1f907 100644
--- a/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix
@@ -8,7 +8,10 @@
 
   # dependencies
   bleak-retry-connector,
+  bluetooth-adapters,
+  bluetooth-auto-recovery,
   freezegun,
+  habluetooth,
   paho-mqtt,
   pytest,
   pytest-aiohttp,
@@ -23,10 +26,7 @@
   # optional-dependencies
   aiohasupervisor,
   aiousbwatcher,
-  bluetooth-adapters,
-  bluetooth-auto-recovery,
   bluetooth-data-tools,
-  habluetooth,
   serialx,
   infrared-protocols,
   rf-protocols,
@@ -46,7 +46,10 @@ buildPythonPackage {
 
   dependencies = [
     bleak-retry-connector
+    bluetooth-adapters
+    bluetooth-auto-recovery
     freezegun
+    habluetooth
     paho-mqtt
     pytest
     pytest-aiohttp
@@ -59,11 +62,7 @@ buildPythonPackage {
     syrupy
   ];
 
-  pythonRelaxDeps = [
-    "paho-mqtt"
-    "pytest"
-    "syrupy"
-  ];
+  pythonRelaxDeps = true;
 
   pythonRemoveDeps = [ "homeassistant" ]; # circular
 
@@ -71,10 +70,7 @@ buildPythonPackage {
     bluetooth = [
       aiohasupervisor
       aiousbwatcher
-      bluetooth-adapters
-      bluetooth-auto-recovery
       bluetooth-data-tools
-      habluetooth
       serialx
     ];
     infrared = [
