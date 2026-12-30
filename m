From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.25.0 -> 0.26.2
Date: Wed, 30 Dec 2026 04:40:49 +0000
Message-ID: <609277.patch.d6419f68101b@nixpkgs.nixlore.dev>
In-Reply-To: <609277@nixpkgs.nixlore.dev>
References: <609277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609277/commits/d6419f68101be0f1065c6467143ae47c53bfdaa0
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dandavison/delta/releases/tag/0.26.2
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/de/delta/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 4b30cf02e75d..140694f163af 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
   pkg-config,
   oniguruma,
-  libgit2,
+  libgit2_2,
   sqlite,
   stdenv,
   git,
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.25.0";
+  version = "0.26.2";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-EpqhbfRy5hY1x8RLrn0YjetHkyMmxK3bqrBkKExnrKs=";
+    hash = "sha256-iylFYWQnHOXIhCYGIViv9nAGlBeLyIe9a3dtOsFf56M=";
   };
 
-  cargoHash = "sha256-vZp85HmxWAf6SGhfuyBjNXxLgt9kDdWE7RQo+1J8TLg=";
+  cargoHash = "sha256-0opE/SSY190WTvv8mFaPTWBn1ZA7cpkNSxdWLLDvh8U=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     oniguruma
-    libgit2
+    libgit2_2
     sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
