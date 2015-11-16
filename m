From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten and emscripten-fastcomp: add platforms
Date: Mon, 16 Nov 2015 17:03:48 +0000
Message-ID: <11068.patch.86898c0a1a31@nixpkgs.nixlore.dev>
In-Reply-To: <11068@nixpkgs.nixlore.dev>
References: <11068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11068/commits/86898c0a1a314d1eb4e278d7267e8ea30870c6c6
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten-fastcomp/default.nix | 1 +
 pkgs/development/compilers/emscripten/default.nix          | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/emscripten-fastcomp/default.nix b/pkgs/development/compilers/emscripten-fastcomp/default.nix
index bb820f9820d3..330fa2a7939f 100644
--- a/pkgs/development/compilers/emscripten-fastcomp/default.nix
+++ b/pkgs/development/compilers/emscripten-fastcomp/default.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/kripken/emscripten-fastcomp;
     description = "emscripten llvm";
+    platforms = platforms.all;
     maintainers = with maintainers; [ bosu ];
     license = stdenv.lib.licenses.ncsa;
   };
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index daa2ea3113c3..0264c9d36d9b 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/kripken/emscripten;
     description = "An LLVM-to-JavaScript Compiler";
+    platforms = platforms.all;
     maintainers = with maintainers; [ bosu ];
     license = licenses.ncsa;
   };
