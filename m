From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: 0.78 -> 0.85
Date: Thu, 16 Apr 2020 18:34:01 +0000
Message-ID: <85393.patch.33f269afef4b@nixpkgs.nixlore.dev>
In-Reply-To: <85393@nixpkgs.nixlore.dev>
References: <85393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85393/commits/33f269afef4b8c7b9c600fdf45ff9cefa5225901
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed UTF-8 bug
---
 pkgs/development/interpreters/clojure/babashka.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
index db849bb542de..1f8f9c05cf50 100644
--- a/pkgs/development/interpreters/clojure/babashka.nix
+++ b/pkgs/development/interpreters/clojure/babashka.nix
@@ -1,24 +1,25 @@
-{ stdenv, fetchurl, graalvm8 }:
+{ stdenv, fetchurl, graalvm8, glibcLocales }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
   pname = "babashka";
-  version = "0.0.78";
+  version = "0.0.85";
 
   reflectionJson = fetchurl {
     name = "reflection.json";
     url = "https://github.com/borkdude/${pname}/releases/download/v${version}/${pname}-${version}-reflection.json";
-    sha256 = "1m1nwdxjsc6bkdzkbsll316ly0c3qxaimjzyfph1220irjxnm7xf";
+    sha256 = "05w552ryc3hb2cj9ybcax1nml1jl77g7p42i2nzphm9j922ks0sz";
   };
 
   src = fetchurl {
     url = "https://github.com/borkdude/${pname}/releases/download/v${version}/${pname}-${version}-standalone.jar";
-    sha256 = "01w990zk5qjrbnc846snh6na002kdyrlrfnqwg03ibx20g3mr7if";
+    sha256 = "0jrq1snha3204ikf45ncdqmq9hllq7z13kn35sksgj36ias4qby5";
   };
 
   dontUnpack = true;
-
-  buildInputs = [ graalvm8 ];
+  
+  LC_ALL = "en_US.UTF-8";
+  buildInputs = [ graalvm8 glibcLocales ];
 
   buildPhase = ''
     native-image \
