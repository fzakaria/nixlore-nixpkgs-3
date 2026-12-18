From: "Wyatt Brubaker" <Wyattabrubaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aranym: 1.1.0 -> 2.1.0
Date: Fri, 18 Dec 2026 23:57:20 +0000
Message-ID: <604454.patch.0677d3bf89d3@nixpkgs.nixlore.dev>
In-Reply-To: <604454@nixpkgs.nixlore.dev>
References: <604454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604454/commits/0677d3bf89d3a30baebaf4223eaba209946b1070
X-GitHub-Login: MonkeFaceMode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aranym/aranym/compare/ARANYM_1_1_0...ARANYM_2_1_0
---
 pkgs/by-name/ar/aranym/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
index d04ab99ee0b0..7faaef6a7f6c 100644
--- a/pkgs/by-name/ar/aranym/package.nix
+++ b/pkgs/by-name/ar/aranym/package.nix
@@ -12,21 +12,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aranym";
-  version = "1.1.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "aranym";
     repo = "aranym";
     rev = "ARANYM_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-dtcLIA1oC6sPOeGTRmXhMEbuLan9/JWTbQvO5lp3gKo=";
+    hash = "sha256-32XU4hgeQ29BvU5pd422heF2x4KzWZyTNdpEERKTIGE=";
   };
 
   patches = [
-    (fetchpatch {
-      name = "fix-menu-flicker";
-      url = "https://github.com/aranym/aranym/commit/dbead3155c4ca9f26898b597438a6b2497c99136.patch";
-      hash = "sha256-hC8WjQs/NCA1L25ERub6+MmfkOOuYA6aNufskhPXUrc=";
-    })
   ];
 
   nativeBuildInputs = [
