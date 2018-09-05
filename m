From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cargo-edit: add pkgconfig/openssl on non-darwin
Date: Wed, 05 Sep 2018 14:35:51 +0000
Message-ID: <46100.patch.ffde15da8efc@nixpkgs.nixlore.dev>
In-Reply-To: <46100@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100/commits/ffde15da8efcd272edaa864e1b0d8dd72e82fc9e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/cargo-edit/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
index 916dd26a6ab0..c0c1d19bfb62 100644
--- a/pkgs/tools/package-management/cargo-edit/default.nix
+++ b/pkgs/tools/package-management/cargo-edit/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, lib, darwin, rustPlatform, fetchFromGitHub }:
+{ stdenv, lib, darwin
+, rustPlatform, fetchFromGitHub
+, openssl, pkgconfig }:
 
 rustPlatform.buildRustPackage rec {
   name = "cargo-edit-${version}";
@@ -13,6 +15,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "1j7fqswdx6f2i5wr0pdavdvcv18j1l27a8ighr75p7f54apa27l8";
 
+  nativeBuildInputs = lib.optional (!stdenv.isDarwin) pkgconfig;
+  buildInputs = lib.optional (!stdenv.isDarwin) openssl;
   propagatedBuildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
   meta = with lib; {
