From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluemap: fix rendering of `--help`, use binary wrapper
Date: Fri, 18 Dec 2026 07:24:10 +0000
Message-ID: <604087.patch.f7aa3343649e@nixpkgs.nixlore.dev>
In-Reply-To: <604087@nixpkgs.nixlore.dev>
References: <604087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604087/commits/f7aa3343649e6cbdf102ea23b4154d14947b480d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluemap/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluemap/package.nix b/pkgs/by-name/bl/bluemap/package.nix
index d238cc989cdf..a5bb7eaa4f11 100644
--- a/pkgs/by-name/bl/bluemap/package.nix
+++ b/pkgs/by-name/bl/bluemap/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  makeWrapper,
+  makeBinaryWrapper,
   javaPackages,
 }:
 let
@@ -19,11 +19,13 @@ stdenvNoCC.mkDerivation rec {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   installPhase = ''
     runHook preInstall
-    makeWrapper ${jre}/bin/java $out/bin/bluemap --add-flags "-jar $src"
+    makeBinaryWrapper ${jre}/bin/java $out/bin/bluemap \
+      --add-flags "-jar $src" \
+      --set-default BLUEMAP_COMMAND bluemap
     runHook postInstall
   '';
 
