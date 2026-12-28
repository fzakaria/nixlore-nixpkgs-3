From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/63] perl: vendor JSON-PP-4.19
Date: Mon, 28 Dec 2026 03:13:27 +0000
Message-ID: <608321.patch.efea0431d77d@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/efea0431d77d5bc2b0f302ab5251b05be6b741f4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031327.agKBS6ItqPbVRKywtt_cQAPw3287hL7S4kRwlGftsoQ@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/cross.patch     |  4 +---
 pkgs/development/interpreters/perl/interpreter.nix | 14 +++++++++++---
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/perl/cross.patch b/pkgs/development/interpreters/perl/cross.patch
index 48a40801ced1..89c2433c788c 100644
--- a/pkgs/development/interpreters/perl/cross.patch
+++ b/pkgs/development/interpreters/perl/cross.patch
@@ -268,13 +268,11 @@ diff --git a/cpan/JSON-PP/lib/JSON/PP.pm b/cpan/JSON-PP/lib/JSON/PP.pm
 index fc8fcbc8f0..cda7b90c65 100644
 --- a/cpan/JSON-PP/lib/JSON/PP.pm
 +++ b/cpan/JSON-PP/lib/JSON/PP.pm
-@@ -12,6 +12,6 @@ package JSON::PP;
+@@ -12,4 +12,4 @@ package JSON::PP;
 
  use Carp ();
 -use Scalar::Util qw(blessed reftype refaddr);
 +use builtin qw(blessed reftype refaddr);
- #use Devel::Peek;
-
 
 diff --git a/cpan/CPAN-Meta/lib/Parse/CPAN/Meta.pm b/cpan/CPAN-Meta/lib/Parse/CPAN/Meta.pm
 --- a/cpan/CPAN-Meta/lib/Parse/CPAN/Meta.pm
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index aab19976dafe..1ae653de2a54 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -134,6 +134,13 @@ let
         hash = "sha256-YTK4GJbI10d0vay07cpsHt77GqlylWz5bgStQmx38gw=";
       };
     }
+    {
+      path = "cpan/JSON-PP";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.19.tar.gz";
+        hash = "sha256-1TQAaMP2Q5N5j7t3y3khRbjdvv2m/Tibtcx2Qr8hPv8=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
@@ -205,8 +212,8 @@ stdenv.mkDerivation (
           ''
       )
       + ''
-        # Perl core omits these standalone files. The Makefile loads POSIX too early.
-        rm cpan/CPAN/{Makefile.PL,scripts/cpan-mirrors}
+        # Perl core omits these standalone files. The Makefiles load POSIX and lib too early.
+        rm cpan/CPAN/{Makefile.PL,scripts/cpan-mirrors} cpan/JSON-PP/Makefile.PL
 
         # Perl's build system uses the src variable, and its value may end up in
         # the output in some cases (when cross-compiling).
@@ -369,7 +376,8 @@ stdenv.mkDerivation (
           preCheck = ''
             # Vendoring strips the executable bit from tml.
             chmod +x cpan/CPAN-Meta-YAML/t/tml
-            make META.yml
+            # Regenerate metadata with the vendored YAML and JSON serializers.
+            make regen_meta
             # Weird test failure, can't even understand what it's about
             # Disable the test for now
             sed -i '/ext\/Pod-Html\/t\/htmldir3.*/d' MANIFEST
