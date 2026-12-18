From: "Wyatt Brubaker" <Wyattabrubaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aranym: add monkefacemode as maintainer
Date: Fri, 18 Dec 2026 23:57:19 +0000
Message-ID: <604454.patch.8e9a420d7bc6@nixpkgs.nixlore.dev>
In-Reply-To: <604454@nixpkgs.nixlore.dev>
References: <604454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604454/commits/8e9a420d7bc6e75432f9444b0d845b272f7bba94
X-GitHub-Login: MonkeFaceMode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aranym/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
index 3eb9615755f7..7faaef6a7f6c 100644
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
@@ -63,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "aranym";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.monkefacemode ];
     platforms = lib.platforms.unix;
     # never successfully built on Hydra for darwin or aarch64 linux
     broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
