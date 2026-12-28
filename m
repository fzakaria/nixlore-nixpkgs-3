From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.closest_intent: 0.4.0 -> 0.5.0
Date: Mon, 28 Dec 2026 12:14:35 +0000
Message-ID: <608443.patch.c56809c06976@nixpkgs.nixlore.dev>
In-Reply-To: <608443@nixpkgs.nixlore.dev>
References: <608443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608443/commits/c56809c0697686042e322f6824ce2c6316535a06
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charludo/hass-closest-intent/compare/v0.4.0...v0.5.0

Changelog: https://github.com/charludo/hass-closest-intent/releases/tag/v0.5.0
---
 .../custom-components/closest_intent/package.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
index 49c99188d6f3..48feb90849b5 100644
--- a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
@@ -4,21 +4,22 @@
   fetchFromGitHub,
   rapidfuzz,
   # Test dependencies
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytest-asyncio,
   pyyaml,
+  voluptuous,
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
   owner = "charludo";
   domain = "closest_intent";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass-closest-intent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gWLMOUSQfGde7Q/vaWPbs3pWbjIRmco/oJuCnJ5QtvA=";
+    hash = "sha256-EqaUktFuEYCp8B7BW9Zd3lChp9QF/x/uRE2CIbN5eqw=";
   };
 
   dependencies = [
@@ -26,9 +27,10 @@ buildHomeAssistantComponent (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest9_1CheckHook
     pytest-asyncio
     pyyaml
+    voluptuous
   ];
 
   meta = {
