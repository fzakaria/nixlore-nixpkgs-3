From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microsoft_gsl: use fetchFromGitHub
Date: Fri, 03 May 2019 18:11:28 +0000
Message-ID: <60884.patch.4c305b73b6de@nixpkgs.nixlore.dev>
In-Reply-To: <60884@nixpkgs.nixlore.dev>
References: <60884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60884/commits/4c305b73b6de2e453d7c2e7e410f287837e7aa17
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromGitHub has friendlier ways to download sources. Use it instead
of fetchgit for microsoft_gsl.
---
 pkgs/development/libraries/microsoft_gsl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
index 0902c6b37c8b..b63de43fd9b1 100644
--- a/pkgs/development/libraries/microsoft_gsl/default.nix
+++ b/pkgs/development/libraries/microsoft_gsl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, catch, cmake
+{ stdenv, fetchFromGitHub, catch, cmake
 }:
 
 let
@@ -8,8 +8,9 @@ stdenv.mkDerivation rec {
   name = "microsoft_gsl-${version}";
   version = "2.0.0";
 
-  src = fetchgit {
-    url = "https://github.com/Microsoft/GSL.git";
+  src = fetchFromGitHub {
+    owner = "Microsoft";
+    repo = "GSL";
     rev = "v${version}";
     sha256 = "1kxfca9ik934nkzyn34ingkyvwpc09li81cg1yc6vqcrdw51l4ri";
   };
