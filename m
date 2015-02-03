From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] Port gotags to buildGoPackage
Date: Tue, 03 Feb 2015 17:16:56 +0000
Message-ID: <6119.patch.67f34cbd0d3c@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/67f34cbd0d3c4141570eab655b845f86e2c4ec72
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gotags/default.nix | 28 ++++++++++-------------
 pkgs/development/tools/gotags/deps.nix    | 27 ----------------------
 2 files changed, 12 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/development/tools/gotags/deps.nix

diff --git a/pkgs/development/tools/gotags/default.nix b/pkgs/development/tools/gotags/default.nix
index 5fec8c181a89..c7d265a10dc6 100644
--- a/pkgs/development/tools/gotags/default.nix
+++ b/pkgs/development/tools/gotags/default.nix
@@ -1,23 +1,19 @@
-{ stdenv, lib, go, fetchurl, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
-  name = "gotags";
+with goPackages;
 
-  src = import ./deps.nix {
-    inherit stdenv lib fetchgit fetchhg fetchbzr fetchFromGitHub;
-  };
-
-  buildInputs = [ go ];
+buildGoPackage rec {
+  rev = "a60c6a1b171faedc44354bd437d965e5e3bdc220";
+  name = "gotags-${lib.strings.substring 0 7 rev}";
 
-  buildPhase = ''
-    export GOPATH=$src
-    go build -v -o gotags github.com/jstemmer/gotags
-  '';
+  goPackagePath = "github.com/jstemmer/gotags";
 
-  installPhase = ''
-    mkdir -p $out/bin
-    mv gotags $out/bin
-  '';
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "jstemmer";
+    repo = "gotags";
+    sha256 = "1drbypby0isdmkq44jmlv59k3jrwvq2jciaccxx2qc2nnx444fkq";
+  };
 
   meta = with lib; {
     description = "Ctags-compatible tag generator for Go";
diff --git a/pkgs/development/tools/gotags/deps.nix b/pkgs/development/tools/gotags/deps.nix
deleted file mode 100644
index 97e77bdd977e..000000000000
--- a/pkgs/development/tools/gotags/deps.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, lib, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
-
-let
-  goDeps = [
-    {
-      root = "github.com/jstemmer/gotags";
-      src = fetchFromGitHub {
-        owner = "jstemmer";
-        repo = "gotags";
-        rev = "a60c6a1b171faedc44354bd437d965e5e3bdc220";
-        sha256 = "1drbypby0isdmkq44jmlv59k3jrwvq2jciaccxx2qc2nnx444fkq";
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
