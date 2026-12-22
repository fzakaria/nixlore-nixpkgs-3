From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale-ls: 0.6.0 -> 0.6.2
Date: Tue, 22 Dec 2026 21:33:11 +0000
Message-ID: <606156.patch.3e764164f4c4@nixpkgs.nixlore.dev>
In-Reply-To: <606156@nixpkgs.nixlore.dev>
References: <606156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606156/commits/3e764164f4c4a2476c23167d3a7f0f17d5dbfe03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
index b1507d67487f..0d4613df34f7 100644
--- a/pkgs/by-name/va/vale-ls/package.nix
+++ b/pkgs/by-name/va/vale-ls/package.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vale-ls";
-  version = "0.6.0";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "vale-cli";
     repo = "vale-ls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cAhABQ7n6SiFDcjGQgNe1LBtunR4k2izEywSffSu0rU=";
+    hash = "sha256-Cv0LKDRHaWlpbOmEouSLhSOexDWK7RA3HaFvaKrvufQ=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.OPENSSL_NO_VENDOR = true;
 
-  cargoHash = "sha256-6VotndueXjZR5nN4Eu/QIxP6ykTlVEkG+SuCL2T3mY0=";
+  cargoHash = "sha256-affCoCfnWc/SHGMaiCUpHPUinuoQ4bj4BrnNjYNWgRQ=";
 
   postInstall = ''
     wrapProgram $out/bin/vale-ls \
