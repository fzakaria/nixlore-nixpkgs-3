From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cvc5: 1.4.2 -> 1.5.0
Date: Mon, 30 Nov 2026 18:24:43 +0000
Message-ID: <595697.patch.1d87de37712f@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/1d87de37712f57e55bb7ee576752e2587ca772b2
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cv/cvc5/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index 19b4bf870d73..f73e3b8e3a79 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cvc5";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "cvc5";
     repo = "cvc5";
     tag = "cvc5-${finalAttrs.version}";
-    hash = "sha256-GhqYYTbn0mh/EjoXy9ovKWRtFXYoeuHGp0KuYvfwH7w=";
+    hash = "sha256-rGtvNxCRoW8gNLVjwXDaY3IAps0j3rY7kPndJCbyWcw=";
   };
 
   __structuredAttrs = true;
@@ -48,7 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals javaBindings [ jdk ];
   buildInputs = [
     cadical'.dev
-    symfpu
+    # Bug fixes from the cvc5 source tree
+    (symfpu.overrideAttrs {
+      postPatch = ''
+        for p in ${finalAttrs.src}/cmake/deps-utils/symfpu-*.patch; do
+          patch -p1 < "$p"
+        done
+      '';
+    })
     gmp
     gtest
     boost
@@ -80,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-performance theorem prover and SMT solver";
     mainProgram = "cvc5";
     homepage = "https://cvc5.github.io";
+    changelog = "https://github.com/cvc5/cvc5/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ shadaj ];
