From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauon: use finalAttrs
Date: Fri, 25 Dec 2026 17:01:51 +0000
Message-ID: <607298.patch.b5aefb014938@nixpkgs.nixlore.dev>
In-Reply-To: <607298@nixpkgs.nixlore.dev>
References: <607298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607298/commits/b5aefb0149389f6e25285b37d468b3fee1131035
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index ba2b357a3362..e38fb5d2944e 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -32,19 +32,23 @@
   rustPlatform,
   withDiscordRPC ? true,
 }:
-let
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tauon-music-box";
   version = "14.0.0";
+
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-IKPNXKVI1hDrl3uJEBqYu2HU4YewaP1L0tJ6bup3YG8=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
     pname = "lrclib-solver";
-    inherit version;
-    src = "${src}/src/lrclib-solver";
+    inherit (finalAttrs) version;
+    src = "${finalAttrs.src}/src/lrclib-solver";
     cargoHash = "sha256-uNEf0d462W9mJHGLeAE/aLjpyzKT5orKZ7BYQ+53msY=";
 
     meta = {
@@ -57,11 +61,6 @@ let
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
   };
-in
-python3Packages.buildPythonApplication {
-  pname = "tauon-music-box";
-  pyproject = true;
-  inherit version src;
 
   postUnpack = ''
     rmdir source/src/phazor/kissfft
@@ -185,16 +184,16 @@ python3Packages.buildPythonApplication {
     mkdir -p $out/share/icons/hicolor/scalable/apps
     install -Dm644 extra/tauonmb{,-symbolic}.svg $out/share/icons/hicolor/scalable/apps
 
-    ln -s ${lib.getExe lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver
+    ln -s ${lib.getExe finalAttrs.lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver
   '';
 
-  passthru = { inherit lrclib-solver; };
+  passthru = { inherit (finalAttrs) lrclib-solver; };
 
   meta = {
     description = "Linux desktop music player from the future";
     mainProgram = "tauon";
     homepage = "https://tauonmusicbox.rocks/";
-    changelog = "https://github.com/Taiko2k/Tauon/releases/tag/v${version}";
+    changelog = "https://github.com/Taiko2k/Tauon/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       jansol
@@ -202,4 +201,4 @@ python3Packages.buildPythonApplication {
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
