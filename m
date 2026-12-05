From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] sequoia-git: 0.6.0 -> 0.6.1
Date: Sat, 05 Dec 2026 22:12:47 +0000
Message-ID: <598119.patch.17076da790ce@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/17076da790ce791fbed843c436ad655724be0a26
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-git/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index 2e1efa681a5e..afd298a3a134 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   libgit2,
   rustPlatform,
   fetchFromGitLab,
@@ -8,6 +9,7 @@
   sqlite,
   pkg-config,
   installShellFiles,
+  cacert,
   gnupg,
   gitMinimal,
   libfaketime,
@@ -15,18 +17,19 @@
 }:
 rustPlatform.buildRustPackage (final: {
   pname = "sequoia-git";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-git";
     rev = "v${final.version}";
-    hash = "sha256-1nSFzpz0Rl9uoE59teP3o7PduSmA20QEhe+fvTM6JGA=";
+    hash = "sha256-5NLzT0l/yCYcOIcI9Eu3CFgSzGriTzwqxFCGoRIRvlE=";
   };
 
-  cargoHash = "sha256-/9/nTqCRi74TMToWQjtnnzQ8en+nqKT8gUipNcHTxvs=";
+  cargoHash = "sha256-rsMmWUQtFiQ37mK/jmy7um0a7j0TAM8vJ4mXHSIrQQM=";
 
   buildInputs = [
+    aws-lc
     libgit2
     openssl.dev
     nettle_3.dev
@@ -40,6 +43,7 @@ rustPlatform.buildRustPackage (final: {
   ];
 
   nativeCheckInputs = [
+    cacert
     gnupg
     gitMinimal
     libfaketime
