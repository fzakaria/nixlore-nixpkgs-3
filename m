From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-one-mono: use installFonts
Date: Fri, 01 Jan 2027 22:32:38 +0000
Message-ID: <610328.patch.7b6b5351d242@nixpkgs.nixlore.dev>
In-Reply-To: <610328@nixpkgs.nixlore.dev>
References: <610328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610328/commits/7b6b5351d242092a50bb68b91a95d7350cfd151e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-one-mono/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/intel-one-mono/package.nix b/pkgs/by-name/in/intel-one-mono/package.nix
index d079e57fba8c..c660c6ebab29 100644
--- a/pkgs/by-name/in/intel-one-mono/package.nix
+++ b/pkgs/by-name/in/intel-one-mono/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   unzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -22,14 +23,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 -t $out/share/fonts/truetype/ ttf/*.ttf
-    install -Dm644 -t $out/share/fonts/opentype/ otf/*.otf
-    runHook postInstall
-  '';
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
 
   meta = {
     description = "Intel One Mono, an expressive monospaced font family that’s built with clarity, legibility, and the needs of developers in mind";
