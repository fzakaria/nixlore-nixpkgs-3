From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gyre-fonts: 2.501 -> 2.609
Date: Wed, 23 Dec 2026 19:13:37 +0000
Message-ID: <606582.patch.8148b4f548e7@nixpkgs.nixlore.dev>
In-Reply-To: <606582@nixpkgs.nixlore.dev>
References: <606582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606582/commits/8148b4f548e7a415b8c972e822edcd4c12707f08
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/gy/gyre-fonts/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index 7e0710ae9566..5aae0a35cd6a 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -2,26 +2,22 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gyre-fonts";
-  version = "2.501";
+  version = "2.609";
 
   src = fetchzip {
-    url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg${
+    url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tex_gyre-otf-${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }otf.zip";
-    hash = "sha256-mRPI/rDsx1vDVItG7h29I7VNPYqgSPqChXS6/gVgfNc=";
+    }-31_03_2026.zip";
+    stripRoot = false;
+    hash = "sha256-HptoQLWzzxinHL2DbO8dPealzCB/nvfCsXI9GXKKZso=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D --mode=444 --target-directory=$out/share/fonts/opentype *.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "OpenType fonts from the Gyre project, suitable for use with (La)TeX";
