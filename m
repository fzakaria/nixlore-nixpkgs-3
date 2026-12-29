From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] f5_6: use installFonts
Date: Tue, 29 Dec 2026 23:00:38 +0000
Message-ID: <609192.patch.fa2e45cc8f7a@nixpkgs.nixlore.dev>
In-Reply-To: <609192@nixpkgs.nixlore.dev>
References: <609192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609192/commits/fa2e45cc8f7a7b78cb71f7e7a23cb3a282b8836b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f5/f5_6/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/f5/f5_6/package.nix b/pkgs/by-name/f5/f5_6/package.nix
index 4c72fd55c8b4..0976af7b6815 100644
--- a/pkgs/by-name/f5/f5_6/package.nix
+++ b/pkgs/by-name/f5/f5_6/package.nix
@@ -1,4 +1,5 @@
 {
+  installFonts,
   lib,
   stdenvNoCC,
   fetchzip,
@@ -18,13 +19,12 @@ stdenvNoCC.mkDerivation {
     stripRoot = false;
   };
 
-  installPhase = ''
-    runHook preInstall
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://dotcolon.net/font/f5_6/";
