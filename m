From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.waste_collection_schedule: 2.37.2 -> 3.0.0
Date: Thu, 31 Dec 2026 04:41:26 +0000
Message-ID: <609709.patch.24ab1f372a9e@nixpkgs.nixlore.dev>
In-Reply-To: <609709@nixpkgs.nixlore.dev>
References: <609709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609709/commits/24ab1f372a9ec76a2078676845df371b58c23ad3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mampfes/hacs_waste_collection_schedule/compare/v2.37.2...v3.0.0

Changelog: https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/v3.0.0
---
 .../waste_collection_schedule/package.nix     | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index ad068b77ba2b..52c140222762 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -2,36 +2,46 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  babel,
   beautifulsoup4,
   curl-cffi,
+  freezegun,
+  gitMinimal,
+  holidays,
   homeassistant,
   icalendar,
   icalevents,
-  jinja2,
   lxml,
   pdfminer-six,
   pycryptodome,
   pypdf,
+  pytest-asyncio,
   pytestCheckHook,
-  pyyaml,
-  requests,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "2.37.2";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = "v${version}";
-    hash = "sha256-cYUmF19K0KiwFiGfru2TwAaLrhCSvad1PrZgntKvfJI=";
+    hash = "sha256-0y49UximepfXCCak29iLTbxH+mJ9OSQtO6yMyRALz9A=";
   };
 
+  postPatch = ''
+    # https://github.com/mampfes/hacs_waste_collection_schedule/pull/8898
+    substituteInPlace custom_components/waste_collection_schedule/waste_collection_schedule/tls.py \
+      --replace-fail 'encoding="ascii"' 'encoding="utf-8"'
+  '';
+
   dependencies = [
+    babel
     beautifulsoup4
     curl-cffi
+    holidays
     icalendar
     icalevents
     lxml
@@ -41,11 +51,11 @@ buildHomeAssistantComponent rec {
   ];
 
   nativeCheckInputs = [
+    freezegun
+    gitMinimal
     homeassistant
-    jinja2
+    pytest-asyncio
     pytestCheckHook
-    pyyaml
-    requests
   ];
 
   meta = {
