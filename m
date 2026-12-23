From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.planta: 1.6.0 -> 1.6.1
Date: Wed, 23 Dec 2026 12:31:08 +0000
Message-ID: <606388.patch.baa6cde54409@nixpkgs.nixlore.dev>
In-Reply-To: <606388@nixpkgs.nixlore.dev>
References: <606388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606388/commits/baa6cde544092d6131fb6aca627874af2931389a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/planta/package.nix    | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/planta/package.nix b/pkgs/servers/home-assistant/custom-components/planta/package.nix
index 5ebf5660d97d..f9d71aee7c53 100644
--- a/pkgs/servers/home-assistant/custom-components/planta/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/planta/package.nix
@@ -2,19 +2,18 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  stringcase,
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
   owner = "natekspencer";
   domain = "planta";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-planta";
     tag = finalAttrs.version;
-    hash = "sha256-ul7FjtEd4+rLQdRohLb4JEMVMyEXttenreYcmCpUvuI=";
+    hash = "sha256-eprd5FfJjJEvQD9I3X3LEz/ZjDWQpu271s5SfuLD6eM=";
   };
 
   postPatch = ''
@@ -22,8 +21,6 @@ buildHomeAssistantComponent (finalAttrs: {
       --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
   '';
 
-  dependencies = [ stringcase ];
-
   meta = {
     description = "Home Assistant integration for the Planta plant care app";
     homepage = "https://github.com/natekspencer/ha-planta";
