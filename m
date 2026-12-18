From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] feather-tk: 0.4.0 -> 0.21.0
Date: Fri, 18 Dec 2026 12:16:16 +0000
Message-ID: <604187.patch.09a186b50596@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/09a186b5059646d4c395ed636ef8174ad95685ce
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218121616.hZaYZ-U8v2Li-Lxo45naLs1cW1myWTLlm-2nUBF4JQQ@z>

---
 pkgs/by-name/fe/feather-tk/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 7c49fba59346..a7027b3a2c91 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -22,17 +22,18 @@
   enableTests ? false,
   enableExamples ? false,
   enableShared ? !stdenv.hostPlatform.isStatic,
+  sdl3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feather-tk";
-  version = "0.4.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "feather-tk";
     tag = finalAttrs.version;
-    hash = "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw=";
+    hash = "sha256-OwRFzfbs8pG0i0E3aAc6SddMpOUCfS9wJJE0Ilj0lD8=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    sdl3
     freetype
     glfw
     lunasvg
