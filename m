From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/55] home-assistant-custom-components.gtfs-realtime: 0.4.13 -> 0.4.14
Date: Sat, 19 Dec 2026 22:24:29 +0000
Message-ID: <604828.patch.dcaf7caf5809@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/dcaf7caf5809fb84b144d442bd77b7e4e8eafb0a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bcpearce/homeassistant-gtfs-realtime/compare/0.4.13...0.4.14

Changelog: https://github.com/bcpearce/homeassistant-gtfs-realtime/releases/tag/0.4.14
---
 .../custom-components/gtfs-realtime/package.nix             | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
index 3224941fec38..b640011eaf22 100644
--- a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -7,18 +7,19 @@
   pytest-freezer,
   pytest-homeassistant-custom-component,
   pytestCheckHook,
+  tqdm,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "bcpearce";
   domain = "gtfs_realtime";
-  version = "0.4.13";
+  version = "0.4.14";
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "homeassistant-gtfs-realtime";
     tag = version;
-    hash = "sha256-KGhUDflAiUJGHFEIwrwjCmroLs81a6G+fr/EdYCT9cQ=";
+    hash = "sha256-tVgMTLnkOeeXKskxf8dvCuaBDKZS+L3UNK5L/GvjkEc=";
   };
 
   dependencies = [ gtfs-station-stop ];
@@ -28,6 +29,7 @@ buildHomeAssistantComponent rec {
     pytest-freezer
     pytest-homeassistant-custom-component
     pytestCheckHook
+    tqdm
   ];
 
   disabledTests = [
