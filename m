From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yanone-kaffeesatz: build from source, use installFonts
Date: Mon, 15 Jun 2026 00:50:47 +0000
Message-ID: <531833.patch.219feb1cd37b@nixpkgs.nixlore.dev>
In-Reply-To: <531833@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833/commits/219feb1cd37b7121f0f99fafac47b01a4ebf47c3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yanone-kaffeesatz/package.nix | 47 ++++++++++++++-----
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
index c07038cd4374..805b7b4ad555 100644
--- a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
+++ b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
@@ -1,32 +1,57 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
+  python3Packages,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "yanone-kaffeesatz";
-  version = "2004";
+  version = "2.003-unstable-2023-12-13";
 
-  src = fetchzip {
-    url = "https://yanone.de/2015/data/UIdownloads/Yanone%20Kaffeesatz.zip";
-    stripRoot = false;
-    hash = "sha256-8yAB73UJ77/c8/VLqiFeT1KtoBQzOh+vWrI+JA2dCoY=";
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "yanone";
+    repo = "kaffeesatz";
+    rev = "104c0ced99e8390bf5b138c5ca6065c0f5fcc333";
+    hash = "sha256-iOTehvcM4RdDz0HF4AW6mOjOGfAa40HeuwUo847Ph1M=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installFonts
+    python3Packages.gftools
+  ];
 
-    install -Dm644 *.otf -t $out/share/fonts/opentype
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
 
+  buildPhase = ''
+    runHook preBuild
+    # Remove prebuilt fonts
+    rm -r fonts
+    gftools builder sources/config.yaml
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
     runHook postInstall
   '';
 
   meta = {
     description = "Free font classic";
-    maintainers = with lib.maintainers; [ mt-caret ];
+    maintainers = with lib.maintainers; [
+      mt-caret
+      pancaek
+    ];
     platforms = with lib.platforms; all;
-    homepage = "https://yanone.de/fonts/kaffeesatz/";
+    homepage = "https://yanone.de";
     license = lib.licenses.ofl;
   };
 }
