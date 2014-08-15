From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix gox being a cross compile tool without a cross compilation toolchain
Date: Fri, 15 Aug 2014 01:46:58 +0000
Message-ID: <3600.patch.5a7fbf55a345@nixpkgs.nixlore.dev>
In-Reply-To: <3600@nixpkgs.nixlore.dev>
References: <3600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3600/commits/5a7fbf55a3451664eef1f3f79b42c29b314c8f0d
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/gox.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/gox.nix b/pkgs/development/compilers/go/gox.nix
index da40b7570fe5..f7f0b80020bf 100644
--- a/pkgs/development/compilers/go/gox.nix
+++ b/pkgs/development/compilers/go/gox.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, go, fetchFromGitHub }:
+{ stdenv, lib, go, fetchFromGitHub, makeWrapper }:
 
 let
   goDeps = [
@@ -37,12 +37,20 @@ stdenv.mkDerivation rec {
 
   src = sources;
 
-  propagatedBuildInputs = [ go ];
+  buildInputs = [ go makeWrapper ];
+
 
   installPhase = ''
     mkdir -p $out/bin
     export GOPATH=$src
     go build -v -o $out/bin/gox github.com/mitchellh/gox
+    
+    # create a cross-compiler version of go and wrap gox to use it
+    cp -r ${go}/share/go $out/go
+    chmod -R +w $out/go
+    export GOROOT=$out/go
+    $out/bin/gox -build-toolchain
+    wrapProgram $out/bin/gox --set GOROOT $out/go
   '';
 
   meta = with lib; {
