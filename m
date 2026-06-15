From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yanone-kaffeesatz: build from source, use installFonts
Date: Mon, 15 Jun 2026 00:50:47 +0000
Message-ID: <531833.patch.22ee8f3f7c1c@nixpkgs.nixlore.dev>
In-Reply-To: <531833@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833/commits/22ee8f3f7c1c6d1367f3a0d8f0d6a608888badfb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yanone-kaffeesatz/package.nix | 64 +++++++++++++++----
 1 file changed, 53 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
index c07038cd4374..3dbc63e24fa3 100644
--- a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
+++ b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
@@ -1,32 +1,74 @@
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
 
-    install -Dm644 *.otf -t $out/share/fonts/opentype
+  nativeBuildInputs = [
+    yq-go
+    installFonts
+    python3Packages.fontmake
+    python3Packages.fontbakery
+    python3Packages.gftools
+  ];
 
+  dontUseNinjaBuild = true;
+  dontUseNinjaInstall = true;
+
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
+  # Patch out references to venv and 'venv' make target to avoid a bunch of warnings
+  # So the underlying 'venv/touchfile' is never run
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "venv: venv/touchfile" "" \
+      --replace-fail "build.stamp: venv" "build.stamp:" \
+      --replace-fail "test: venv build.stamp" "test: build.stamp" \
+      --replace-fail "proof: venv build.stamp" "proof: build.stamp" \
+      --replace-fail ". venv/bin/activate; " ""
+  '';
+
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
