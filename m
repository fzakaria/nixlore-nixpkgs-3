From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] tauon: use finalAttrs
Date: Fri, 18 Dec 2026 23:04:07 +0000
Message-ID: <604439.patch.a4d2bf499ff5@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/a4d2bf499ff5a7457293fdb765fc06fd1c69ced4
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 55 +++++++++++++++----------------
 1 file changed, 27 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index cd49a0c7fc1a..6b9e2445922d 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -33,37 +33,19 @@
   withDiscordRPC ? true,
   withTransliteration ? true,
 }:
-let
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tauon";
   version = "15.2.0";
+
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MVOjSNZqs4anroGaeeUMRuzeHU2GVwYSiJtQtGxr5gM=";
   };
 
-  lrclib-solver = rustPlatform.buildRustPackage {
-    pname = "lrclib-solver";
-    inherit version;
-    src = "${src}/src/lrclib-solver";
-    cargoHash = "sha256-uNEf0d462W9mJHGLeAE/aLjpyzKT5orKZ7BYQ+53msY=";
-
-    meta = {
-      mainProgram = "lrclib-solver";
-      license = lib.licenses.gpl3;
-      maintainers = with lib.maintainers; [
-        jansol
-        alfarel
-      ];
-      platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    };
-  };
-in
-python3Packages.buildPythonApplication {
-  pname = "tauon";
-  pyproject = true;
-  inherit version src;
-
   postUnpack = ''
     rmdir source/src/phazor/kissfft
     ln -s ${kissfft.src} source/src/phazor/kissfft
@@ -192,16 +174,33 @@ python3Packages.buildPythonApplication {
     mkdir -p $out/share/icons/hicolor/scalable/apps
     install -Dm644 extra/tauonmb{,-symbolic}.svg $out/share/icons/hicolor/scalable/apps
 
-    ln -s ${lib.getExe lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver
+    ln -s ${lib.getExe finalAttrs.passthru.lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver
   '';
 
-  passthru = { inherit lrclib-solver; };
+  passthru = {
+    lrclib-solver = rustPlatform.buildRustPackage {
+      pname = "lrclib-solver";
+      inherit (finalAttrs) version;
+      src = "${finalAttrs.src}/src/lrclib-solver";
+      cargoHash = "sha256-uNEf0d462W9mJHGLeAE/aLjpyzKT5orKZ7BYQ+53msY=";
+
+      meta = {
+        mainProgram = "lrclib-solver";
+        license = lib.licenses.gpl3;
+        maintainers = with lib.maintainers; [
+          jansol
+          alfarel
+        ];
+        platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      };
+    };
+  };
 
   meta = {
     description = "Linux desktop music player from the future";
     mainProgram = "tauon";
     homepage = "https://tauonmusicbox.rocks/";
-    changelog = "https://github.com/Taiko2k/Tauon/releases/tag/v${version}";
+    changelog = "https://github.com/Taiko2k/Tauon/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       jansol
@@ -209,4 +208,4 @@ python3Packages.buildPythonApplication {
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
