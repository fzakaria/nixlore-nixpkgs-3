From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/55] home-assistant-custom-components.cable_modem_monitor: 3.14.1 -> 3.14.15
Date: Sat, 19 Dec 2026 22:24:28 +0000
Message-ID: <604828.patch.b8dd121da6f7@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/b8dd121da6f74b84b94742a3fe378f73edda7ff6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/solentlabs/cable_modem_monitor/compare/v3.14.1...v3.14.15

Changelog: https://github.com/solentlabs/cable_modem_monitor/blob/v3.14.15/CHANGELOG.md
---
 .../custom-components/cable_modem_monitor/package.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
index a54689c735ec..9595d8eb7ef8 100644
--- a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   gitMinimal,
   hatchling,
+  icmplib,
   lib,
   pydantic,
   pytestCheckHook,
@@ -17,12 +18,12 @@
   requests,
 }:
 let
-  version = "3.14.1";
+  version = "3.14.15";
   src = fetchFromGitHub {
     owner = "solentlabs";
     repo = "cable_modem_monitor";
     tag = "v${version}";
-    hash = "sha256-ihMFTOsYAUyYusvHFo7SjLEXdOQHK1yVN08doUov3f4=";
+    hash = "sha256-CfBXDd0iv7FXiZYN+42+S9FBtkhwhOslYYl/18ZCbc0=";
     fetchLFS = true;
   };
 
@@ -38,6 +39,7 @@ let
     dependencies = [
       beautifulsoup4
       defusedxml
+      icmplib
       pydantic
       pyyaml
       requests
@@ -72,6 +74,7 @@ let
 
     disabledTestPaths = [
       # test requires `har_capture`
+      "tests/test_check_fixture_pii_serials.py"
       "tests/test_check_fixture_pii_urls.py"
     ];
   };
