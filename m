From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: install go binary to pwd/bin, then copy to $out/bin
Date: Tue, 21 Jun 2016 08:48:00 +0000
Message-ID: <16388.patch.571679e1c9fe@nixpkgs.nixlore.dev>
In-Reply-To: <16388@nixpkgs.nixlore.dev>
References: <16388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16388/commits/571679e1c9fe71aec19abffedcc76e82189bf01e
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.4.nix | 4 +++-
 pkgs/development/compilers/go/1.5.nix | 4 +++-
 pkgs/development/compilers/go/1.6.nix | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
index 17c3cc052177..0e9628becd56 100644
--- a/pkgs/development/compilers/go/1.4.nix
+++ b/pkgs/development/compilers/go/1.4.nix
@@ -107,10 +107,12 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out/bin"
     export GOROOT="$(pwd)/"
-    export GOBIN="$out/bin"
+    export GOBIN="$(pwd)/bin"
     export PATH="$GOBIN:$PATH"
     cd ./src
     ./all.bash
+    cd ../
+    cp $(pwd)/bin/* "$out/bin"
   '';
 
   setupHook = ./setup-hook.sh;
diff --git a/pkgs/development/compilers/go/1.5.nix b/pkgs/development/compilers/go/1.5.nix
index b2eb4b1f246f..10ec9bbbdb15 100644
--- a/pkgs/development/compilers/go/1.5.nix
+++ b/pkgs/development/compilers/go/1.5.nix
@@ -115,11 +115,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out/bin"
     export GOROOT="$(pwd)/"
-    export GOBIN="$out/bin"
+    export GOBIN="$(pwd)/bin"
     export PATH="$GOBIN:$PATH"
     cd ./src
     echo Building
     ./all.bash
+    cd ../
+    cp $(pwd)/bin/* "$out/bin"
   '';
 
   preFixup = ''
diff --git a/pkgs/development/compilers/go/1.6.nix b/pkgs/development/compilers/go/1.6.nix
index be6f1a5402d6..54fc1e612a1d 100644
--- a/pkgs/development/compilers/go/1.6.nix
+++ b/pkgs/development/compilers/go/1.6.nix
@@ -128,11 +128,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out/bin"
     export GOROOT="$(pwd)/"
-    export GOBIN="$out/bin"
+    export GOBIN="$(pwd)/bin"
     export PATH="$GOBIN:$PATH"
     cd ./src
     echo Building
     ./all.bash
+    cd ../
+    cp $(pwd)/bin/* "$out/bin"
   '';
 
   preFixup = ''
