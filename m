From: "lodi" <anthony.lodi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] idris2: 751fd1f -> 884d4ad
Date: Sun, 05 Jan 2020 05:57:49 +0000
Message-ID: <76971.patch.28568f94e446@nixpkgs.nixlore.dev>
In-Reply-To: <76971@nixpkgs.nixlore.dev>
References: <76971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76971/commits/28568f94e4467f324a876afc2c7afa4ff1f85f5d
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index b66897204adb..5c32753e5ba0 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -2,6 +2,7 @@
 
 { stdenv, fetchFromGitHub, makeWrapper, runCommand
 , idris, chez, racket, chickenPkgs
+, clang, gmp
 }:
 
 stdenv.mkDerivation rec {
@@ -11,13 +12,14 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "edwinb";
     repo = "Idris2";
-    rev = "751fd1f36a55dfe17eccd4732d603796e1705ab";
-    sha256 = "097wyj8k4aavsw8b11gq1dgcjsycw2zf9vhzrazzjmxmpcyh1sz3";
+
+    rev = "884d4adad22c9fa014236e1c8ae56da8f18b48b2";
+    sha256 = "0djwx1janzchpm887yw45zxcfppa23nsyhhb9nhgb7x041wcr5my";
   };
 
-  version = "2020-01-11";
+  version = "2020-04-16";
 
-  nativeBuildInputs = [ idris makeWrapper ];
+  nativeBuildInputs = [ idris makeWrapper clang gmp ];
 
   propagatedBuildInputs =
     [ chez
