From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/80] home-assistant-custom-lovelace-modules.sonos-card: 10.12.0 -> 10.15.1
Date: Wed, 16 Dec 2026 21:30:01 +0000
Message-ID: <603416.patch.c4c71639d362@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/c4c71639d362c1ec6cbe077c0604ad9acd4125f5
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/punxaphil/custom-sonos-card/releases/tag/v10.15.1
Diff: https://github.com/punxaphil/custom-sonos-card/compare/v10.12.0...v10.15.1
---
 .../custom-lovelace-modules/sonos-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index 75b30082c39e..bbd7b0976538 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.12.0";
+  version = "10.15.1";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-uG6e0PziN3X4kSf6FuoDkaFnoCVNgVJvz+24150WWNo=";
+    hash = "sha256-RMm5GiEWqQDGHfWP2Y5GXvgNT70FOKlzzjaCs35/Eb8=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
       --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
   '';
 
-  npmDepsHash = "sha256-u41YRqNXk+BvrZkCZjjMLl3yYJidDcELjeA3mgAnt5A=";
+  npmDepsHash = "sha256-x71VpTzUX7PIUxv/KVAB8h3gJhCw8+/zCbcyQZNqHPU=";
 
   installPhase = ''
     runHook preInstall
