From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sonos-card: 10.12.0 -> 10.14.2
Date: Mon, 14 Dec 2026 11:33:11 +0000
Message-ID: <602289.patch.2ae1254e71f1@nixpkgs.nixlore.dev>
In-Reply-To: <602289@nixpkgs.nixlore.dev>
References: <602289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602289/commits/2ae1254e71f1f63cc2e4a6345c627bea61f9d580
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/sonos-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index 75b30082c39e..b90407662f23 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.12.0";
+  version = "10.14.2";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-uG6e0PziN3X4kSf6FuoDkaFnoCVNgVJvz+24150WWNo=";
+    hash = "sha256-4p836hMHLudyOjjmCl21eesXTKrpKlwFzIsGKdpdGSg=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
       --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
   '';
 
-  npmDepsHash = "sha256-u41YRqNXk+BvrZkCZjjMLl3yYJidDcELjeA3mgAnt5A=";
+  npmDepsHash = "sha256-HkA4R/YnrPert3Fg9pi0QUeoIBWTGK/ifllibAXlC/M=";
 
   installPhase = ''
     runHook preInstall
