From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nix-generate-from-cpan: rewrite with wrapCommand
Date: Thu, 05 Jul 2018 15:56:29 +0000
Message-ID: <43074.patch.fe6f4beded8d@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/fe6f4beded8d8fc5030fea33dc6f8ce8b475f1d9
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/nix-generate-from-cpan.nix        | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/maintainers/scripts/nix-generate-from-cpan.nix b/maintainers/scripts/nix-generate-from-cpan.nix
index 82d9ad6077a2..681baeeef6ce 100644
--- a/maintainers/scripts/nix-generate-from-cpan.nix
+++ b/maintainers/scripts/nix-generate-from-cpan.nix
@@ -1,25 +1,16 @@
-{ stdenv, makeWrapper, perl, perlPackages }:
-
-stdenv.mkDerivation {
-  name = "nix-generate-from-cpan-3";
+{ wrapCommand, lib, perl, perlPackages }:
 
+wrapCommand "nix-generate-from-cpan" {
+  version = "3";
   buildInputs = with perlPackages; [
-    makeWrapper perl CPANMeta GetoptLongDescriptive CPANPLUS Readonly Log4Perl
+    perl CPANMeta GetoptLongDescriptive CPANPLUS Readonly Log4Perl
   ];
-
-  phases = [ "installPhase" ];
-
-  installPhase =
-    ''
-      mkdir -p $out/bin
-      cp ${./nix-generate-from-cpan.pl} $out/bin/nix-generate-from-cpan
-      patchShebangs $out/bin/nix-generate-from-cpan
-      wrapProgram $out/bin/nix-generate-from-cpan --set PERL5LIB $PERL5LIB
-    '';
-
-  meta = {
-    maintainers = with stdenv.lib.maintainers; [ eelco rycee ];
+  executable = "${perl}/bin/perl";
+  makeWrapperArgs = [ "--set PERL5LIB $PERL5LIB"
+                      "--add-flags ${./nix-generate-from-cpan.pl}"];
+  meta = with lib; {
+    maintainers = with maintainers; [ eelco rycee ];
     description = "Utility to generate a Nix expression for a Perl package from CPAN";
-    platforms = stdenv.lib.platforms.unix;
+    platforms = platforms.unix;
   };
 }
