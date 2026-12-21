From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] varscan: modernize
Date: Mon, 21 Dec 2026 07:47:42 +0000
Message-ID: <605373.patch.d52029a39545@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/d52029a395450ab9f149af06165c17daf7cad142
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/va/varscan/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/varscan/package.nix b/pkgs/by-name/va/varscan/package.nix
index d748f75bfaad..94ad265aef31 100644
--- a/pkgs/by-name/va/varscan/package.nix
+++ b/pkgs/by-name/va/varscan/package.nix
@@ -6,13 +6,16 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "varscan";
   version = "2.4.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://github.com/dkoboldt/varscan/raw/master/VarScan.v${version}.jar";
-    sha256 = "sha256-6CcjC0epbKsDXFxxeOUImSGh4cjR5INqawL/iOOkwqs=";
+    url = "https://github.com/dkoboldt/varscan/raw/master/VarScan.v${finalAttrs.version}.jar";
+    hash = "sha256-6CcjC0epbKsDXFxxeOUImSGh4cjR5INqawL/iOOkwqs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -21,10 +24,14 @@ stdenv.mkDerivation rec {
   dontUnpack = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/libexec/varscan
     cp $src $out/libexec/varscan/varscan.jar
     mkdir -p $out/bin
     makeWrapper ${jre}/bin/java $out/bin/varscan --add-flags "-jar $out/libexec/varscan/varscan.jar"
+
+    runHook postInstall
   '';
 
   meta = {
@@ -38,7 +45,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dkoboldt/varscan";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [ jbedo ];
+    mainProgram = "varscan";
     platforms = lib.platforms.all;
   };
-
-}
+})
