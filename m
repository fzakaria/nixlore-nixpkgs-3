From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] home-assistant-custom-lovelace-modules.flightradar24: install missing l18n js file
Date: Sun, 11 Jan 2026 05:18:57 +0000
Message-ID: <478929.patch.a13e22590e45@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/a13e22590e459cdfd26719affdfebb7d3661a7ca
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/flightradar24/package.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
index e69868b7031b..511980932140 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir $out
-    cp custom_components/flightradar24/frontend/flightradar24-card.js $out/
+    cp custom_components/flightradar24/frontend/flightradar24-*.js $out/
 
     runHook postInstall
   '';
