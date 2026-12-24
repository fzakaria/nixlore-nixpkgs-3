From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] lenmus: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:00:56 +0000
Message-ID: <606757.patch.056ade188484@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/056ade188484e94c7244ec8256581ea13a87fbab
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenmus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
index 745f08915694..fa309a3c3b96 100644
--- a/pkgs/by-name/le/lenmus/package.nix
+++ b/pkgs/by-name/le/lenmus/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     mkdir res/fonts
     ln -s ${openlilylib-fonts.bravura}/share/lilypond/*/fonts/otf/Bravura.otf res/fonts/Bravura.otf
-    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 res/sounds/FluidR3_GM.sf2
+    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2 res/sounds/FluidR3_GM.sf2
   '';
 
   cmakeFlags = [
