From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.eero: reformat
Date: Mon, 21 Dec 2026 03:22:19 +0000
Message-ID: <605325.patch.4bb5aad62b17@nixpkgs.nixlore.dev>
In-Reply-To: <605325@nixpkgs.nixlore.dev>
References: <605325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605325/commits/4bb5aad62b17b2249d3bc13718a984ee3b288670
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/eero/package.nix        | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/eero/package.nix b/pkgs/servers/home-assistant/custom-components/eero/package.nix
index e5fd06afac1e..a20834dcdd49 100644
--- a/pkgs/servers/home-assistant/custom-components/eero/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/eero/package.nix
@@ -1,16 +1,15 @@
 {
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
   lib,
-  nix-update-script,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
   pypng,
   pyqrcode,
 }:
 
 buildHomeAssistantComponent rec {
-  version = "1.8.1";
   owner = "schmittx";
   domain = "eero";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "schmittx";
@@ -19,20 +18,15 @@ buildHomeAssistantComponent rec {
     hash = "sha256-iAY5ZlJaSZedykIOiRxULbrs+b8iK0pGed3fHbF3b8E=";
   };
 
-  # no tests
-  doCheck = false;
-
-  ignoreVersionRequirement = [
-    "pypng"
-    "pyqrcode"
-  ];
-
   dependencies = [
     pypng
     pyqrcode
   ];
 
-  passthru.updateScript = nix-update-script { };
+  ignoreVersionRequirement = [
+    "pypng"
+    "pyqrcode"
+  ];
 
   meta = {
     description = "Custom component to allow control of Eero networks in Home Assistant";
