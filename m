From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/54] home-assistant-custom-components.bambu_lab: 2.4.1 -> 3.0.1
Date: Sat, 19 Dec 2026 22:24:27 +0000
Message-ID: <604828.patch.b62be3c03b0c@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/b62be3c03b0c9d6d69069dcd42fb7e91c040d9e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222427.ujN8X8Vx1upBKDW7AHprr5B-YpCykr7VW75waQSCGz8@z>

Diff: https://github.com/greghesp/ha-bambulab/compare/v2.4.1...v3.0.1

Changelog: https://github.com/greghesp/ha-bambulab/releases/tag/v3.0.1
---
 .../home-assistant/custom-components/bambu_lab/package.nix   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
index 1763c9bd8171..bcf98e44922c 100644
--- a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
@@ -14,18 +14,19 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "greghesp";
   domain = "bambu_lab";
-  version = "2.4.1";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-bambulab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yMWlv7sjhi5r7ZRKRF4z71VBDVWridMKDrwlW3U5oC4=";
+    hash = "sha256-A5nQd60CQbJJTzmWtxOKsdiooC9+U7m0FOYFhFK54ZM=";
   };
 
   dependencies = [ beautifulsoup4 ];
 
   nativeCheckInputs = [
+    homeassistant
     paho-mqtt
     pillow
     pytestCheckHook
