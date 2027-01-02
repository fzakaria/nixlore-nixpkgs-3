From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.waste_collection_schedule: use finalAttrs
Date: Sat, 02 Jan 2027 02:49:27 +0000
Message-ID: <610402.patch.2222647f05d3@nixpkgs.nixlore.dev>
In-Reply-To: <610402@nixpkgs.nixlore.dev>
References: <610402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610402/commits/2222647f05d3a5503b182892c46b9c8a3b868857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../waste_collection_schedule/package.nix              | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index 1917cf7639a0..f49c1e573206 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -19,15 +19,15 @@
   pytestCheckHook,
 }:
 
-buildHomeAssistantComponent rec {
+buildHomeAssistantComponent (finalAttrs: {
   owner = "mampfes";
   domain = "waste_collection_schedule";
   version = "3.0.1";
 
   src = fetchFromGitHub {
-    inherit owner;
+    inherit (finalAttrs) owner;
     repo = "hacs_waste_collection_schedule";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-06UfJRos4/fZ98EfnXXhtFdd+fUX6YY16xIV6lB+AXo=";
   };
 
@@ -53,10 +53,10 @@ buildHomeAssistantComponent rec {
   ];
 
   meta = {
-    changelog = "https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/${src.tag}";
+    changelog = "https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/${finalAttrs.src.tag}";
     description = "Home Assistant integration framework for (garbage collection) schedules";
     homepage = "https://github.com/mampfes/hacs_waste_collection_schedule";
     maintainers = with lib.maintainers; [ jamiemagee ];
     license = lib.licenses.mit;
   };
-}
+})
