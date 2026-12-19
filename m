From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] satysfi: enable structuredAttrs, use finalAttrs
Date: Sat, 19 Dec 2026 22:52:45 +0000
Message-ID: <604836.patch.e1c9606cd2d9@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/e1c9606cd2d9942f5ac8f65ed338a576ddd2ce9e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225245.UeICTYKNqco6f-oC9Zs3OuRM6ZPIdhq4RzCPqHjKPNc@z>

---
 pkgs/by-name/sa/satysfi/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index f4887ec115fc..5eaa23e9523b 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -35,22 +35,22 @@ let
   ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   version = "0.0.11";
 in
-ocamlPackages.buildDunePackage {
+ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "satysfi";
   inherit version;
 
   src = fetchFromGitHub {
     owner = "gfngfn";
     repo = "SATySFi";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eeeoUVTGId56SQvrmmMc7nwH/blrXgwcw3+0FLbvc34=";
     fetchSubmodules = true;
   };
 
   preConfigure = ''
     substituteInPlace src/frontend/main.ml --replace-fail \
-    '/usr/local/share/satysfi"; "/usr/share/satysfi' \
-    $out/share/satysfi
+      '/usr/local/share/satysfi"; "/usr/share/satysfi' \
+      $out/share/satysfi
   '';
 
   nativeBuildInputs = with ocamlPackages; [
@@ -88,10 +88,12 @@ ocamlPackages.buildDunePackage {
       $out/share/satysfi/dist/fonts/Junicode.ttf
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/gfngfn/SATySFi";
     description = "Statically-typed, functional typesetting system";
-    changelog = "https://github.com/gfngfn/SATySFi/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/gfngfn/SATySFi/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [
       mt-caret
@@ -99,4 +101,4 @@ ocamlPackages.buildDunePackage {
     platforms = lib.platforms.all;
     mainProgram = "satysfi";
   };
-}
+})
