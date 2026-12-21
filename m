From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] zld: modernize
Date: Mon, 21 Dec 2026 08:33:00 +0000
Message-ID: <605385.patch.d9a804e6d03a@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/d9a804e6d03a61d5aee976b0103b2c86935d4003
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zl/zld/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zl/zld/package.nix b/pkgs/by-name/zl/zld/package.nix
index 6e402a03aeda..0d8fdcbe233d 100644
--- a/pkgs/by-name/zl/zld/package.nix
+++ b/pkgs/by-name/zl/zld/package.nix
@@ -4,25 +4,35 @@
   fetchzip,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zld";
   version = "1.3.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
-    url = "https://github.com/michaeleisel/zld/releases/download/${version}/zld.zip";
-    sha256 = "sha256-w1Pe96sdCbrfYdfBpD0BBXu7cFdW3cpo0PCn1+UyZI8=";
+    url = "https://github.com/michaeleisel/zld/releases/download/${finalAttrs.version}/zld.zip";
+    hash = "sha256-w1Pe96sdCbrfYdfBpD0BBXu7cFdW3cpo0PCn1+UyZI8=";
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp zld $out/bin/
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Faster version of Apple's linker";
     homepage = "https://github.com/michaeleisel/zld";
     license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = [ lib.maintainers.rgnns ];
+    mainProgram = "zld";
     platforms = lib.platforms.darwin;
     hydraPlatforms = [ ];
   };
-}
+})
