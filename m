From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: 0.21.3 -> 0.22.1
Date: Sat, 12 Dec 2026 07:34:21 +0000
Message-ID: <601186.patch.58473ed00889@nixpkgs.nixlore.dev>
In-Reply-To: <601186@nixpkgs.nixlore.dev>
References: <601186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601186/commits/58473ed00889c3f9799484bcf65d85fdf7cedbfe
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 pkgs/by-name/za/zapfast/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index 7fd7803f37d1..c88f2a3f23a8 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  cacert,
   pkg-config,
   cmake,
   makeWrapper,
@@ -37,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zapfast";
-  version = "0.21.3";
+  version = "0.22.1";
 
   __structuredAttrs = true;
 
@@ -45,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "crmne";
     repo = "zapfast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eDXn2wSXK7zYx+6ZUBP2r2ovjsGzHxR3G7REq+ermQY=";
+    hash = "sha256-GA9QSy29+A/u3WLThqxdho9PXUhh98iuIBEv6TYP+KE=";
   };
 
-  cargoHash = "sha256-dL+TQNzkk3iQt4GvCotqgA3QBO4gXDZGLpxQ6mond0Q=";
+  cargoHash = "sha256-EzY1wE6pRH1Q18vw0F4s/UGsnZ7m6qHSEsWxtMhZZKg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -75,6 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ZAPFAST_TEST_RTL_FONT = "${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf";
 
+  nativeCheckInputs = [ cacert ];
+
   cargoTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--lib"
     "--bin"
