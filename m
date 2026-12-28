From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/63] perl: vendor CPAN-2.43
Date: Mon, 28 Dec 2026 03:13:26 +0000
Message-ID: <608321.patch.bc4ee9021bd5@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/bc4ee9021bd55899e97f15a4bbcc10beeafd00cd
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031326.fS5ncoT2rZ96HfyNw2JCj1_o3HQIcP1uWmfDpZVzH2Y@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index b1c5869a0e6b..aab19976dafe 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -127,6 +127,13 @@ let
         hash = "sha256-F3zgUGEkr74++Vg2dh+weZyUG4e3m6xIm93Gzahg2QQ=";
       };
     }
+    {
+      path = "cpan/CPAN";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/A/AN/ANDK/CPAN-2.43.tar.gz";
+        hash = "sha256-YTK4GJbI10d0vay07cpsHt77GqlylWz5bgStQmx38gw=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
@@ -198,6 +205,9 @@ stdenv.mkDerivation (
           ''
       )
       + ''
+        # Perl core omits these standalone files. The Makefile loads POSIX too early.
+        rm cpan/CPAN/{Makefile.PL,scripts/cpan-mirrors}
+
         # Perl's build system uses the src variable, and its value may end up in
         # the output in some cases (when cross-compiling).
         unset src
@@ -357,7 +367,7 @@ stdenv.mkDerivation (
 
         tests.withCheck = finalAttrs.finalPackage.overrideAttrs (_: {
           preCheck = ''
-            # Vendoring strips +x, and the new YAML serializer changes META.yml.
+            # Vendoring strips the executable bit from tml.
             chmod +x cpan/CPAN-Meta-YAML/t/tml
             make META.yml
             # Weird test failure, can't even understand what it's about
