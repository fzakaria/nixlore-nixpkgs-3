From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.waste_collection_schedule: 3.0.0 -> 3.0.1
Date: Sat, 02 Jan 2027 02:49:26 +0000
Message-ID: <610402.patch.423dcc65e0f0@nixpkgs.nixlore.dev>
In-Reply-To: <610402@nixpkgs.nixlore.dev>
References: <610402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610402/commits/423dcc65e0f0cb86f1ac3dd8500f30edab457093
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mampfes/hacs_waste_collection_schedule/compare/v3.0.0...v3.0.1

Changelog: https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/v3.0.1
---
 .../waste_collection_schedule/package.nix              | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index 52c140222762..1917cf7639a0 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -22,21 +22,15 @@
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = "v${version}";
-    hash = "sha256-0y49UximepfXCCak29iLTbxH+mJ9OSQtO6yMyRALz9A=";
+    hash = "sha256-06UfJRos4/fZ98EfnXXhtFdd+fUX6YY16xIV6lB+AXo=";
   };
 
-  postPatch = ''
-    # https://github.com/mampfes/hacs_waste_collection_schedule/pull/8898
-    substituteInPlace custom_components/waste_collection_schedule/waste_collection_schedule/tls.py \
-      --replace-fail 'encoding="ascii"' 'encoding="utf-8"'
-  '';
-
   dependencies = [
     babel
     beautifulsoup4
