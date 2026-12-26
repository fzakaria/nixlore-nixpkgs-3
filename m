From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sonos-card: 10.19.0 -> 10.20.0
Date: Sat, 26 Dec 2026 06:35:02 +0000
Message-ID: <607537.patch.c88afe2f233e@nixpkgs.nixlore.dev>
In-Reply-To: <607537@nixpkgs.nixlore.dev>
References: <607537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607537/commits/c88afe2f233edc9dc0250ca0140daaf0987d37a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/sonos-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index faea70207fef..01f483d7e7a4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.19.0";
+  version = "10.20.0";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-mVxX1IY3A/GtHQ4/JGu6moeViCoMOl51pROTbpBxffU=";
+    hash = "sha256-6950CIDwyDL5ezieuNrs+4UzSUBCPCBRr5vpTkZ8ERU=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
       --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
   '';
 
-  npmDepsHash = "sha256-x71VpTzUX7PIUxv/KVAB8h3gJhCw8+/zCbcyQZNqHPU=";
+  npmDepsHash = "sha256-sk4xT8ICsuCcORVxeph1aKAlvQz9ppORsY5SAEFW8G4=";
 
   installPhase = ''
     runHook preInstall
