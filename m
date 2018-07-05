From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] grepm: use wrapCommand
Date: Thu, 05 Jul 2018 15:56:33 +0000
Message-ID: <43074.patch.612e70215996@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/612e70215996cc52952ab9df39350670e13690c4
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/grepm/default.nix | 29 ++++++----------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/search/grepm/default.nix b/pkgs/applications/search/grepm/default.nix
index 99c149b79d9d..81ca2b056334 100644
--- a/pkgs/applications/search/grepm/default.nix
+++ b/pkgs/applications/search/grepm/default.nix
@@ -1,29 +1,16 @@
-{ stdenv, fetchurl, perlPackages, mutt }:
-
-stdenv.mkDerivation rec {
-  name = "grepm-${version}";
-  version = "0.6";
+{ wrapCommand, bash, fetchurl, perlPackages, mutt, lib }:
 
+let
   src = fetchurl {
     url = "http://www.barsnick.net/sw/grepm";
     sha256 = "0ppprhfw06779hz1b10qvq62gsw73shccsav982dyi6xmqb6jqji";
   };
-
-  phases = [ "installPhase" ];
-
-  buildInputs = [ perlPackages.grepmail mutt ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a $src $out/bin/grepm
-    chmod +x $out/bin/grepm
-    sed -i \
-      -e "s:^grepmail:${perlPackages.grepmail}/bin/grepmail:" \
-      -e "s:^\( *\)mutt:\1${mutt}/bin/mutt:" \
-      $out/bin/grepm
-  '';
-  
-  meta = with stdenv.lib; {
+in wrapCommand "grepm" {
+  version = "0.6";
+  executable = "${bash}/bin/bash";
+  makeWrapperArgs = [ "--add-flags ${src}"
+                      "--prefix PATH : ${lib.makeBinPath [perlPackages.grepmail mutt]}"];
+  meta = with lib; {
     description = "Wrapper for grepmail utilizing mutt";
     homepage = http://www.barsnick.net/sw/grepm.html;
     license = licenses.free;
