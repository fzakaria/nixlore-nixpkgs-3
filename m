From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.localthings: 0.41.0 -> 0.42.0
Date: Sun, 20 Dec 2026 00:59:21 +0000
Message-ID: <604878.patch.00bf5b41367e@nixpkgs.nixlore.dev>
In-Reply-To: <604878@nixpkgs.nixlore.dev>
References: <604878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604878/commits/00bf5b41367eaa5d20d24d1a9f93c2cec3eddb63
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mbillow/localthings/compare/v0.41.0...v0.42.0

Changelog: https://github.com/mbillow/localthings/releases/tag/v0.42.0
---
 .../custom-components/localthings/package.nix               | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
index 71102b2da27d..bf18c4c7b032 100644
--- a/pkgs/servers/home-assistant/custom-components/localthings/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
@@ -5,6 +5,7 @@
   lib,
   pyopenssl,
   pytest-homeassistant-custom-component,
+  pytest-xdist,
   pytestCheckHook,
   smartthings-local,
 }:
@@ -12,13 +13,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mbillow";
   domain = "localthings";
-  version = "0.41.0";
+  version = "0.42.0";
 
   src = fetchFromGitHub {
     owner = "mbillow";
     repo = "localthings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PME2iirhA/15EA6quaFzuQxA9cCJKmRxjnu9H5xUfnc=";
+    hash = "sha256-gE9euTEMf8Xmik2+OP/SkHviVEcuou9WWGVcdggdaOY=";
   };
 
   patches = [
@@ -34,6 +35,7 @@ buildHomeAssistantComponent (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-homeassistant-custom-component
+    pytest-xdist
     pytestCheckHook
   ];
 
