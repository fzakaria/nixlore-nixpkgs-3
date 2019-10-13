From: "MDeltaX" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/instant-messengers/ripcord/default.nix
Date: Sun, 13 Oct 2019 01:26:09 +0000
Message-ID: <71066.patch.ffa37d3e5720@nixpkgs.nixlore.dev>
In-Reply-To: <71066@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066/commits/ffa37d3e5720c7021a2325b49b27cdc16596899a
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh didn't know you could use buttons for this. neat.

yeah, just copy pasted some existing appImage expression. can you recommend a linter/beautifier for nix?

Co-Authored-By: Alex Rice <alexrice999@hotmail.co.uk>
---
 .../networking/instant-messengers/ripcord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
index 5d16bc71d824..9a7529e34bf1 100644
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
@@ -22,7 +22,7 @@ in appimageTools.wrapType2 rec {
     install -m 444 -D ${appimageContents}/Ripcord_Icon.png $out/share/icons/hicolor/512x512/apps/Ripcord_Icon.png
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A desktop chat client for Discord and Slack";
     homepage = "https://cancel.fm/ripcord/";
     license = licenses.unfreeRedistributable;
