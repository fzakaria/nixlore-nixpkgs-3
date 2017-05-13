From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i3lock-pixeled: use substituteInPlace
Date: Sat, 13 May 2017 12:19:16 +0000
Message-ID: <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
In-Reply-To: <25761@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761/commits/1deb1a30c88113a46b794d8e99473d28e99c0b5a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/i3lock-pixeled/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/screensavers/i3lock-pixeled/default.nix b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
index 735bbb5d4277..b14812f920a8 100644
--- a/pkgs/misc/screensavers/i3lock-pixeled/default.nix
+++ b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
@@ -22,11 +22,11 @@ stdenv.mkDerivation rec {
   ];
 
   patchPhase = ''
-    # patch paths
-    sed -i -e "s#i3lock#${pkgs.i3lock}/bin/i3lock#" i3lock-pixeled
-    sed -i -e "s#convert#${pkgs.imagemagick}/bin/convert#" i3lock-pixeled
-    sed -i -e "s#scrot#${pkgs.scrot}/bin/scrot#" i3lock-pixeled
-    sed -i -e "s#playerctl#${pkgs.playerctl}/bin/playerctl#" i3lock-pixeled
+    substituteInPlace i3lock-pixeled \
+       --replace i3lock    "${pkgs.i3lock}/bin/i3lock" \
+       --replace convert   "${pkgs.imagemagick}/bin/convert" \
+       --replace scrot     "${pkgs.scrot}/bin/scrot" \
+       --replace playerctl "${pkgs.playerctl}/bin/playerctl#"
   '';
 
   meta = with stdenv.lib; {
