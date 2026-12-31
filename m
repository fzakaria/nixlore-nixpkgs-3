From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clarity-city: use installFonts
Date: Thu, 31 Dec 2026 00:34:22 +0000
Message-ID: <609641.patch.4dbd17a1b0e6@nixpkgs.nixlore.dev>
In-Reply-To: <609641@nixpkgs.nixlore.dev>
References: <609641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609641/commits/4dbd17a1b0e6e5a427bc55b29076f60072327a8e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clarity-city/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cl/clarity-city/package.nix b/pkgs/by-name/cl/clarity-city/package.nix
index f6e9975102c4..faf602078ac7 100644
--- a/pkgs/by-name/cl/clarity-city/package.nix
+++ b/pkgs/by-name/cl/clarity-city/package.nix
@@ -2,12 +2,18 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "clarity-city";
   version = "1.0.0";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "vmware-archive";
     repo = "clarity-city";
@@ -15,17 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-1POSdd2ICnyNNmGadIujezNK8qvARD0kkLR4yWjs5kA=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 TrueType/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 OpenType/*.otf -t $out/share/fonts/opentype
-    install -Dm644 Webfonts/EOT/*.eot -t $out/share/fonts/eot
-    install -Dm644 Webfonts/WOFF/*.woff -t $out/share/fonts/woff
-    install -Dm644 Webfonts/WOFF2/*.woff2 -t $out/share/fonts/woff2
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Open source sans-serif typeface";
