From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints
Date: Sun, 20 Dec 2026 06:28:21 +0000
Message-ID: <604952.patch.26fbb3e76981@nixpkgs.nixlore.dev>
In-Reply-To: <604952@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952/commits/26fbb3e769811398fd89676eb3310948660b5a31
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/flightradar24/package.nix       | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
index 511980932140..c5b6f727e05b 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
@@ -20,5 +20,9 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "flightradar24-card.js";
+  passthru.entrypoints = [
+    "flightradar24-card.js"
+    "flightradar24-most-tracked-card.js"
+    "flightradar24-tracking-card.js"
+  ];
 }
