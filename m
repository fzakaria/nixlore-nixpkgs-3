From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnu stow: Enable tests.
Date: Thu, 05 Sep 2013 10:14:28 +0000
Message-ID: <915.patch.2acc114d1f8e@nixpkgs.nixlore.dev>
In-Reply-To: <915@nixpkgs.nixlore.dev>
References: <915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/915/commits/2acc114d1f8ed42c940eafb26489939cbf659c47
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/tools/misc/stow/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/stow/default.nix b/pkgs/tools/misc/stow/default.nix
index 5fb0bd650ca7..e0d7985ae07c 100644
--- a/pkgs/tools/misc/stow/default.nix
+++ b/pkgs/tools/misc/stow/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl }:
+{ stdenv, fetchurl, perl, perlPackages }:
 
 stdenv.mkDerivation {
   name = "stow-2.2.0";
@@ -8,7 +8,9 @@ stdenv.mkDerivation {
     sha256 = "01bbsqjmrnd9925s3grvgjnrl52q4w65imrvzy05qaij3pz31g46";
   };
 
-  buildInputs = [ perl ];
+  buildInputs = [ perl perlPackages.TestOutput ];
+
+  doCheck = true;
 
   meta = {
     description = "Stow is a tool for managing the installation of multiple software packages in the same run-time directory tree.";
