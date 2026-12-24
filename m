From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] easyabc: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:00:53 +0000
Message-ID: <606757.patch.2f1a0e5f7a6b@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/2f1a0e5f7a6b148b0f6eee2bbf317a87be4a24c2
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyabc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easyabc/package.nix b/pkgs/by-name/ea/easyabc/package.nix
index 47be8da95473..764c4a35727b 100644
--- a/pkgs/by-name/ea/easyabc/package.nix
+++ b/pkgs/by-name/ea/easyabc/package.nix
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication {
   patches = [
     (replaceVars ./hardcoded-paths.patch {
       fluidsynth = "${fluidsynth}/lib/libfluidsynth.so";
-      soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
+      soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2";
       ghostscript = "${ghostscript}/bin/gs";
     })
   ];
