From: "Daniel Barlow" <dan@telent.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-closure needs build system mkdir and jq
Date: Fri, 29 Jun 2018 23:30:40 +0000
Message-ID: <42794.patch.f9f6ddc083f2@nixpkgs.nixlore.dev>
In-Reply-To: <42794@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794/commits/f9f6ddc083f2183f042bfcf1d0bba8e42b920110
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make make-closure work when cross-compiling
---
 pkgs/build-support/closure-info.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index 58d70b4b0631..28f2802a5bce 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -4,7 +4,7 @@
 # "nix-store --load-db" and "nix-store --register-validity
 # --hash-given".
 
-{ stdenv, coreutils, jq }:
+{ stdenv, coreutils, jq, buildPackages }:
 
 { rootPaths }:
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
   exportReferencesGraph.closure = rootPaths;
 
-  PATH = "${coreutils}/bin:${jq}/bin";
+  PATH = "${buildPackages.coreutils}/bin:${buildPackages.jq}/bin";
 
   builder = builtins.toFile "builder"
     ''
