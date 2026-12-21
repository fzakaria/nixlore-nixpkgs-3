From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.eero: 1.8.1 -> 1.10.0
Date: Mon, 21 Dec 2026 03:22:20 +0000
Message-ID: <605325.patch.10f773e493a7@nixpkgs.nixlore.dev>
In-Reply-To: <605325@nixpkgs.nixlore.dev>
References: <605325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605325/commits/10f773e493a704757365be2d8d0d3713df1aabc1
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/eero/package.nix       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/eero/package.nix b/pkgs/servers/home-assistant/custom-components/eero/package.nix
index a20834dcdd49..bea4957e281d 100644
--- a/pkgs/servers/home-assistant/custom-components/eero/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/eero/package.nix
@@ -4,23 +4,25 @@
   buildHomeAssistantComponent,
   pypng,
   pyqrcode,
+  python-dateutil,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "schmittx";
   domain = "eero";
-  version = "1.8.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "schmittx";
     repo = "home-assistant-eero";
     tag = version;
-    hash = "sha256-iAY5ZlJaSZedykIOiRxULbrs+b8iK0pGed3fHbF3b8E=";
+    hash = "sha256-uZyrpJ6O5MsX5u3cmAChc/gGoZTkgYAx8KfwJX+ftjk=";
   };
 
   dependencies = [
     pypng
     pyqrcode
+    python-dateutil
   ];
 
   ignoreVersionRequirement = [
