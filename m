From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] Port gocode to buildGoPackage
Date: Tue, 03 Feb 2015 17:16:58 +0000
Message-ID: <6119.patch.9896829c4954@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/9896829c49546dd04c418a201c933501237f0f0d
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gocode/default.nix | 28 ++++++++++-------------
 pkgs/development/tools/gocode/deps.nix    | 27 ----------------------
 2 files changed, 12 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/development/tools/gocode/deps.nix

diff --git a/pkgs/development/tools/gocode/default.nix b/pkgs/development/tools/gocode/default.nix
index 30e4b79ee38b..0472f5aaaa3f 100644
--- a/pkgs/development/tools/gocode/default.nix
+++ b/pkgs/development/tools/gocode/default.nix
@@ -1,23 +1,19 @@
-{ stdenv, lib, go, fetchurl, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
-  name = "gocode";
+with goPackages;
 
-  src = import ./deps.nix {
-    inherit stdenv lib fetchgit fetchhg fetchbzr fetchFromGitHub;
+buildGoPackage rec {
+  rev = "9b760fdb16f18eafbe0cd274527efd2bd89dfa78";
+  name = "gocode-${lib.strings.substring 0 7 rev}";
+  goPackagePath = "github.com/nsf/gocode";
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "nsf";
+    repo = "gocode";
+    sha256 = "0d1wl0x8jkaav6lcfzs70cr6gy0p88cbk5n3p19l6d0h9xz464ax";
   };
 
-  buildInputs = [ go ];
-
-  buildPhase = ''
-    export GOPATH=$src
-    go build -v -o gocode github.com/nsf/gocode
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv gocode $out/bin
-  '';
+  subPackages = [ "./" ];
 
   meta = with lib; {
     description = "An autocompletion daemon for the Go programming language";
diff --git a/pkgs/development/tools/gocode/deps.nix b/pkgs/development/tools/gocode/deps.nix
deleted file mode 100644
index 4fd0578496d4..000000000000
--- a/pkgs/development/tools/gocode/deps.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, lib, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
-
-let
-  goDeps = [
-    {
-      root = "github.com/nsf/gocode";
-      src = fetchFromGitHub {
-        owner = "nsf";
-        repo = "gocode";
-        rev = "9b760fdb16f18eafbe0cd274527efd2bd89dfa78";
-        sha256 = "0d1wl0x8jkaav6lcfzs70cr6gy0p88cbk5n3p19l6d0h9xz464ax";
-      };
-    }
-  ];
-
-in
-
-stdenv.mkDerivation rec {
-  name = "go-deps";
-
-  buildCommand =
-    lib.concatStrings
-      (map (dep: ''
-              mkdir -p $out/src/`dirname ${dep.root}`
-              ln -s ${dep.src} $out/src/${dep.root}
-            '') goDeps);
-}
