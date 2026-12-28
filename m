From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/63] perlPackages.XMLParser: 2.46 -> 2.61
Date: Mon, 28 Dec 2026 03:12:36 +0000
Message-ID: <608321.patch.a408bd8d6656@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/a408bd8d66562e117f73e455e8acf2333fba0c64
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 ...01-HACK-Assumes-Expat-paths-are-good.patch | 45 -------------------
 pkgs/top-level/perl-packages.nix              | 27 ++++++-----
 2 files changed, 15 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch

diff --git a/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch b/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
deleted file mode 100644
index add6d9df3b7f..000000000000
--- a/pkgs/development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From e996904128653c67b04ddbdb1e10cef158098957 Mon Sep 17 00:00:00 2001
-From: Samuel Dionne-Riel <samuel@dionne-riel.com>
-Date: Fri, 6 Dec 2019 23:00:51 -0500
-Subject: [PATCH] [HACK]: Assumes Expat paths are good.
-
-The `check_lib` check fails with the cross-compilation build platform's
-Perl, since apparently `mktemp` is missing...
-
-Even then, side-stepping the issue, it seems it is not actually enough
-to work, as the compilation fails.
----
- Makefile.PL | 17 +++++++++++------
- 1 file changed, 11 insertions(+), 6 deletions(-)
-
-diff --git a/Makefile.PL b/Makefile.PL
-index 505d1df..fc38b76 100644
---- a/Makefile.PL
-+++ b/Makefile.PL
-@@ -29,12 +29,17 @@ foreach (@ARGV) {
- @ARGV = @replacement_args;
- 
- unless (
--    check_lib(    # fill in what you prompted the user for here
--        lib     => [qw(expat)],
--        header  => ['expat.h'],
--        incpath => $expat_incpath,
--        ( $expat_libpath ? ( libpath => $expat_libpath ) : () ),
--    )
-+    #check_lib(    # fill in what you prompted the user for here
-+    #    lib     => [qw(expat)],
-+    #    header  => ['expat.h'],
-+    #    incpath => $expat_incpath,
-+    #    ( $expat_libpath ? ( libpath => $expat_libpath ) : () ),
-+    #)
-+    # The check_lib implementation fails horribly with cross-compilation.
-+    # We are giving known good paths to expat.
-+    # And in all cases, the previous behaviour of not actually failing
-+    # seemed to work just fine :/.
-+    false
- ) {
-     warn <<'Expat_Not_Installed;';
- 
--- 
-2.23.0
-
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 38b7566e002a..84757fe8b389 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39272,24 +39272,27 @@ with self;
 
   XMLParser = buildPerlPackage {
     pname = "XML-Parser";
-    version = "2.46";
+    version = "2.61";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-2.46.tar.gz";
-      hash = "sha256-0zEzJJHFHMz7TLlP/ET5zXM3jmGEmNSjffngQ2YcUV0=";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-2.61.tar.gz";
+      hash = "sha256-2f8U7JWxQ3wo6YdnpZmdKU9eN/B0R7csCTLTCrHnQxE=";
     };
-    patches = [ ../development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch ];
-    postPatch =
-      lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-        substituteInPlace Expat/Makefile.PL --replace 'use English;' '#'
-      ''
-      + lib.optionalString stdenv.hostPlatform.isCygwin ''
-        sed -i -e "s@my \$compiler = File::Spec->catfile(\$path, \$cc\[0\]) \. \$Config{_exe};@my \$compiler = File::Spec->catfile(\$path, \$cc\[0\]) \. (\$^O eq 'cygwin' ? \"\" : \$Config{_exe});@" inc/Devel/CheckLib.pm
-      '';
+    nativeBuildInputs = [ FileShareDirInstall ];
+    postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+      substituteInPlace Makefile.PL --replace-fail 'check_lib(' '1 || check_lib('
+      # miniperl cannot load IO::Dir for File::ShareDir::Install.
+      sed -i '/^use File::ShareDir::Install;/d; /^install_share /d; /^sub MY::postamble {/,/^}/d' Makefile.PL
+      mkdir -p blib/arch/auto/share/dist
+      cp -r share blib/arch/auto/share/dist/XML-Parser
+    '';
     makeMakerFlags = [
       "EXPATLIBPATH=${pkgs.expat.out}/lib"
       "EXPATINCPATH=${pkgs.expat.dev}/include"
     ];
-    propagatedBuildInputs = [ LWP ];
+    propagatedBuildInputs = [
+      FileShareDir
+      LWP
+    ];
     meta = {
       description = "Perl module for parsing XML documents";
       license = with lib.licenses; [
