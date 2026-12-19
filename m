From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] home-assistant: 2026.12.2 -> 2026.12.3
Date: Sat, 19 Dec 2026 22:23:52 +0000
Message-ID: <604828.patch.8458e3eee458@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/8458e3eee4585862be198296626e9c75794491cd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222352.Fbn7HAzg5xOlChzM9zsQ00ElOXsEZ6pO-0YVCZSAXHI@z>

Diff: https://github.com/home-assistant/core/compare/2026.12.2...2026.12.3

Changelog: https://github.com/home-assistant/core/releases/tag/2026.12.3
---
 pkgs/servers/home-assistant/component-packages.nix | 2 +-
 pkgs/servers/home-assistant/default.nix            | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index b18729a46df0..ee92e5f24cac 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.12.2";
+  version = "2026.12.3";
   components = {
     "3_day_blinds" =
       ps: with ps; [
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index a9360dbf6dc9..860318459fc3 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -141,7 +141,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.12.2";
+  hassVersion = "2026.12.3";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -162,13 +162,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-UjdTBNb6KIELFHvDXJpu2EZuXNJU+Q3036s6MO2KBGM=";
+    hash = "sha256-bN6IqmuDYQYDuakDWbRDWwTsnH/lABxiIIBzX/gqA/g=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-njEyEe2n9sUbglUNEyoiVW3rQQ23y55XJ6c2Kijf5Rc=";
+    hash = "sha256-SivhGICvg69rWqTQXxGlklxVL19WXlwhK1zYocUCFV0=";
   };
 
   build-system = with python3Packages; [
