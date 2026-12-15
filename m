From: "DOCtorActoAntohich" <doctoractoantohich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xiu: 0.14.0 -> 0.17.0
Date: Tue, 15 Dec 2026 12:42:28 +0000
Message-ID: <602755.patch.f4ef1e5638c1@nixpkgs.nixlore.dev>
In-Reply-To: <602755@nixpkgs.nixlore.dev>
References: <602755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602755/commits/f4ef1e5638c1a0d5e82377c389aab9cc3a080f67
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added ffmpeg to nativeBuildInputs cos it's required for tests

patched a test that relies on target dir layout
---
 pkgs/by-name/xi/xiu/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xi/xiu/package.nix b/pkgs/by-name/xi/xiu/package.nix
index 0bad1a5396c1..93e2f8d82c78 100644
--- a/pkgs/by-name/xi/xiu/package.nix
+++ b/pkgs/by-name/xi/xiu/package.nix
@@ -7,24 +7,26 @@
   pkg-config,
   rustPlatform,
   stdenv,
+  ffmpeg-headless,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xiu";
-  version = "0.14.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "harlanc";
     repo = "xiu";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gaYXyPwiT0R6ssUWs6VPpqk39QR/gzEVROSk0UpTquY=";
+    hash = "sha256-pRumNWKAwxOmZ88X+B5xNC/LjNqvy4xoFcPdFNt0yok=";
   };
 
-  cargoHash = "sha256-hJV78hHptCAu7A8A0qCvwhPOIcxjffowrtJDjKHJ588=";
+  cargoHash = "sha256-9mQ2Uta8aZQsWUHsnjqAXseeRzzkr7ASdkLtDwhl5x0=";
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    ffmpeg-headless
   ];
 
   buildInputs = [
@@ -34,6 +36,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#tests-relying-on-the-structure-of-the-target-directory-tests-relying-on-the-structure-of-the-target-directory
+  postPatch = ''
+    substituteInPlace protocol/srt/tests/srt_tests.rs \
+      --replace-fail "target/debug" "target/${stdenv.hostPlatform.rust.rustcTarget}/release"
+  '';
+
   env.OPENSSL_NO_VENDOR = 1;
 
   meta = {
