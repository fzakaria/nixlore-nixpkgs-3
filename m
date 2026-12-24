From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] zandronum: drop soundfont rename
Date: Thu, 24 Dec 2026 03:00:59 +0000
Message-ID: <606757.patch.96944b847411@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/96944b847411bc63cd0b7c2fe6c6e81328ec88c1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zandronum/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
index 4ee029e48576..161b2061a543 100644
--- a/pkgs/by-name/za/zandronum/package.nix
+++ b/pkgs/by-name/za/zandronum/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (!serverOnly) ''
     sed -i \
       -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
-      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
       src/sound/music_fluidsynth_mididevice.cpp
   '';
 
