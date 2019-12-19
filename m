From: "gustavderdraache" <gustavderdrache@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oniguruma: move cmakeFlags per feedback
Date: Thu, 19 Dec 2019 15:20:02 +0000
Message-ID: <75950.patch.8445a0f803a7@nixpkgs.nixlore.dev>
In-Reply-To: <75950@nixpkgs.nixlore.dev>
References: <75950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75950/commits/8445a0f803a71d6f0f8c31dfb3c1605d1e279358
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oniguruma/default.nix | 5 ++++-
 pkgs/top-level/static.nix                        | 4 +++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/oniguruma/default.nix b/pkgs/development/libraries/oniguruma/default.nix
index e9041993657e..969e3d3e7be8 100644
--- a/pkgs/development/libraries/oniguruma/default.nix
+++ b/pkgs/development/libraries/oniguruma/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake }:
+{ stdenv, fetchFromGitHub, cmake, staticOnly ? false }:
 
 stdenv.mkDerivation rec {
   pname = "onig";
@@ -13,6 +13,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = []
+    ++ stdenv.lib.optional staticOnly "-DBUILD_SHARED_LIBS=OFF";
+
   meta = with stdenv.lib; {
     homepage = https://github.com/kkos/oniguruma;
     description = "Regular expressions library";
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 33cd6c47f7fb..c8f677239809 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -244,5 +244,7 @@ in {
   
   python27 = super.python27.override { static = true; };
 
-  oniguruma = super.oniguruma.overrideAttrs (_: { cmakeFlags = ["-DBUILD_SHARED_LIBS=OFF"]; });
+  oniguruma = super.oniguruma.override {
+    staticOnly = true;
+  };
 }
