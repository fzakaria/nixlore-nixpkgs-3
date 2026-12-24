From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/mpd: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:01:01 +0000
Message-ID: <606757.patch.eea82421e6cf@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/eea82421e6cf25f209bb4c9da29fc3018230a662
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 880a5cd2d9e0..a2ae315c274b 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -35,7 +35,7 @@ let
       decoder = (pureBlockSettings.decoder or [ ]) ++ [
         {
           plugin = "fluidsynth";
-          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
+          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2";
         }
       ];
     };
