From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tetrio-desktop: use fetchzip for darwin
Date: Thu, 31 Dec 2026 12:57:21 +0000
Message-ID: <609806.patch.97fd6d9e6dd9@nixpkgs.nixlore.dev>
In-Reply-To: <609806@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806/commits/97fd6d9e6dd95bdfbd8015d69e704f3d58fa9c56
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-desktop/package.nix | 29 ++++++++++++----------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index 9923f0bc34fa..77fd2aa8b6a8 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchzip,
-  fetchurl,
   dpkg,
   makeWrapper,
   addDriverRunpath,
@@ -23,9 +22,15 @@ let
       hash = "sha256-/PYQXtzcIdAdJGycrrRDSsNPmPHehOGdFY2YdVv02Lc=";
       nativeBuildInputs = [ dpkg ];
     };
-    aarch64-darwin = fetchurl {
+    aarch64-darwin = fetchzip {
       url = "https://tetr.io/about/desktop/builds/${version}/TETR.IO%20Setup%20arm64.dmg";
-      hash = "sha256-muqL1GUM27XdPzeFpYfOjXvuD7V0i5RsIMcxb3nmwm8=";
+      hash = "sha256-pwE18m37v6jTkg738Yy2S2Fo4b6ThiCKS8SrE8zRwhI=";
+      nativeBuildInputs = [ _7zz ];
+      stripRoot = false;
+      # remove symlink into build directory
+      postFetch = ''
+        rm "$out/Applications"
+      '';
     };
   };
 in
@@ -35,21 +40,15 @@ stdenv.mkDerivation {
 
   src = srcs.${system} or (throw "Unsupported system: ${system}");
 
-  nativeBuildInputs = lib.optionals (!isDarwin) [ makeWrapper ] ++ lib.optionals isDarwin [ _7zz ];
-
-  sourceRoot = lib.optionalString isDarwin "TETR.IO.app";
-
-  unpackPhase = lib.optionalString isDarwin ''
-    7zz x $src
-  '';
+  nativeBuildInputs = lib.optionals (!isDarwin) [ makeWrapper ];
 
   installPhase =
     if isDarwin then
       ''
         runHook preInstall
 
-        mkdir -p "$out/Applications/TETR.IO.app"
-        cp -R . "$out/Applications/TETR.IO.app"
+        mkdir -p "$out/Applications"
+        cp -R TETR.IO.app "$out/Applications"
 
         ${lib.optionalString withTetrioPlus ''
           cp ${tetrio-plus} "$out/Applications/TETR.IO.app/Contents/Resources/app.asar"
@@ -95,12 +94,16 @@ stdenv.mkDerivation {
       Play multiplayer games against friends and foes all over the world, or claim a spot on the leaderboards - the stacker future is yours!
     '';
     mainProgram = "tetrio";
+    mainDarwinApp = "TETR.IO.app";
     maintainers = with lib.maintainers; [
       huantian
       anish
       rozodru
     ];
-    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
 }
