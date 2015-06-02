From: "jzellner" <jeffz@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix goimports build, use buildGoPackage
Date: Tue, 02 Jun 2015 18:00:55 +0000
Message-ID: <8135.patch.be03ca926239@nixpkgs.nixlore.dev>
In-Reply-To: <8135@nixpkgs.nixlore.dev>
References: <8135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8135/commits/be03ca926239742932d05c8eb4a52bf3e3053a56
X-GitHub-Login: sofuture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/goimports/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/goimports/default.nix b/pkgs/development/tools/goimports/default.nix
index 91bd207581da..2a8c897ce5ba 100644
--- a/pkgs/development/tools/goimports/default.nix
+++ b/pkgs/development/tools/goimports/default.nix
@@ -1,11 +1,12 @@
-{ stdenv, lib, go, fetchurl, fetchgit, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+with goPackages;
+
+buildGoPackage rec {
   rev = "7534f4943d94a318edde90212439e538ed54cdde";
   version = "git-2015-04-26";
   name = "goimports-${version}";
-
-  buildInputs = [ go ];
+  goPackagePath = "golang.org/x/tools";
 
   src = fetchFromGitHub {
     inherit rev;
@@ -14,15 +15,9 @@ stdenv.mkDerivation rec {
     sha256 = "12ybykrn92l7awav0wkx9yqpc5z0pdwwi29qs9mdr2xspx61rb50";
   };
 
-  buildPhase = ''
-    export GOPATH=$src
-    go build -v -o goimports golang.org/x/tools/cmd/goimports
-  '';
+  subPackages = [ "cmd/goimports" ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    mv goimports $out/bin
-  '';
+  dontInstallSrc = true;
 
   meta = with lib; {
     description = "Import management tool for go";
