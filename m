From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints, install missing files
Date: Sun, 20 Dec 2026 06:28:21 +0000
Message-ID: <604952.patch.2a58d5c53886@nixpkgs.nixlore.dev>
In-Reply-To: <604952@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952/commits/2a58d5c538867f02573832479341448af8577580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/flightradar24/package.nix     | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
index e69868b7031b..c5b6f727e05b 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
@@ -15,10 +15,14 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir $out
-    cp custom_components/flightradar24/frontend/flightradar24-card.js $out/
+    cp custom_components/flightradar24/frontend/flightradar24-*.js $out/
 
     runHook postInstall
   '';
 
-  passthru.entrypoint = "flightradar24-card.js";
+  passthru.entrypoints = [
+    "flightradar24-card.js"
+    "flightradar24-most-tracked-card.js"
+    "flightradar24-tracking-card.js"
+  ];
 }
