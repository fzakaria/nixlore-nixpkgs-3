From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] spacebar: modernize
Date: Mon, 21 Dec 2026 08:32:59 +0000
Message-ID: <605385.patch.83f0fcbdffb3@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/83f0fcbdffb33b5b0ca3d5f47a5f6ab9662efead
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/spacebar/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
index a75a090546fb..1425322c8cc5 100644
--- a/pkgs/by-name/sp/spacebar/package.nix
+++ b/pkgs/by-name/sp/spacebar/package.nix
@@ -4,22 +4,29 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "spacebar";
   version = "1.4.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cmacrae";
     repo = "spacebar";
-    rev = "v${version}";
-    sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/share/man/man1/
     cp ./bin/spacebar $out/bin/spacebar
     cp ./doc/spacebar.1 $out/share/man/man1/spacebar.1
+
+    runHook postInstall
   '';
 
   meta = {
@@ -27,6 +34,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/cmacrae/spacebar";
     platforms = lib.platforms.darwin;
     maintainers = [ lib.maintainers.cmacrae ];
+    mainProgram = "spacebar";
     license = lib.licenses.mit;
   };
-}
+})
