From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimThemes: use sane name and description
Date: Thu, 24 Oct 2019 16:47:44 +0000
Message-ID: <71924.patch.4989165f399d@nixpkgs.nixlore.dev>
In-Reply-To: <71924@nixpkgs.nixlore.dev>
References: <71924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71924/commits/4989165f399d57dc138d01e6fd016af56111ad36
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/slim/themes.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/display-managers/slim/themes.nix b/pkgs/applications/display-managers/slim/themes.nix
index b1be24f3e1d6..0745717f7468 100644
--- a/pkgs/applications/display-managers/slim/themes.nix
+++ b/pkgs/applications/display-managers/slim/themes.nix
@@ -7,7 +7,7 @@ let
     {fullName, src, version ? "testing"}:
 
     stdenv. mkDerivation rec {
-      name = "${fullName}-${version}";
+      name = "${fullName}-slim-theme-${version}";
 
       inherit src;
 
@@ -16,12 +16,12 @@ let
       dontBuild = true;
 
       installPhase = ''
-        install -dm755 $out/share/slim/themes/${name}
-        install -m644 * $out/share/slim/themes/${name}
+        install -dm755 $out/share/slim/themes/${fullName}
+        install -m644 * $out/share/slim/themes/${fullName}
       '';
 
       meta = {
-        description = "Slim theme for ${fullName}";
+        description = "A theme for SLiM (Simple Login Manager)";
         platforms = stdenv.lib.platforms.linux;
       };
     };
@@ -174,7 +174,7 @@ in {
   };
 
   nixosSlim = buildTheme {
-    fullName = "nixos-slim";
+    fullName = "nixos";
     src = fetchurl {
       url = "https://github.com/jagajaga/nixos-slim-theme/archive/2.0.tar.gz";
       sha256 = "0lldizhigx7bjhxkipii87y432hlf5wdvamnfxrryf9z7zkfypc8";
