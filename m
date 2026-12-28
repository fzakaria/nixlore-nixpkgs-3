From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/63] perl: vendor CPAN-Meta-YAML-0.022
Date: Mon, 28 Dec 2026 03:12:43 +0000
Message-ID: <608321.patch.e5593b81d40b@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/e5593b81d40b5d0a3de130a0b8deee9649e061a8
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/cross.patch     |  4 ++--
 pkgs/development/interpreters/perl/interpreter.nix | 10 ++++++++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/cross.patch b/pkgs/development/interpreters/perl/cross.patch
index 46ed70bbeb7c..48a40801ced1 100644
--- a/pkgs/development/interpreters/perl/cross.patch
+++ b/pkgs/development/interpreters/perl/cross.patch
@@ -76,11 +76,11 @@ index 746abd63bc..c55d7cd2d0 100644
  use strict;
  use warnings;
 +no warnings 'experimental::builtin';
- package CPAN::Meta::YAML; # git description: v1.75-3-g85169f1
+ package CPAN::Meta::YAML; # git description: v1.77-3-g6ba8864
  # XXX-INGY is 5.8.1 too old/broken for utf8?
  # XXX-XDG Lancaster consensus was that it was sufficient until
 @@ -650,27 +651,29 @@ sub _dump_string {
-     join '', map { "$_\n" } @lines;
+     join '', map "$_\n", @lines;
  }
 
 -sub _has_internal_string_value {
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 1c10b1b19338..1b3682bb0ed7 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -113,6 +113,13 @@ let
         hash = "sha256-cJp9xKIlloPrL4nghexwz3Q3ENlQUQ5Insbdyj64DGg=";
       };
     }
+    {
+      path = "cpan/CPAN-Meta-YAML";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/E/ET/ETHER/CPAN-Meta-YAML-0.022.tar.gz";
+        hash = "sha256-yskTWtm5nRqy/B+oUOa7ImNGNSwlQMS+e8ClD5YgQhg=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
@@ -343,6 +350,9 @@ stdenv.mkDerivation (
 
         tests.withCheck = finalAttrs.finalPackage.overrideAttrs (_: {
           preCheck = ''
+            # Vendoring strips +x, and the new YAML serializer changes META.yml.
+            chmod +x cpan/CPAN-Meta-YAML/t/tml
+            make META.yml
             # Weird test failure, can't even understand what it's about
             # Disable the test for now
             sed -i '/ext\/Pod-Html\/t\/htmldir3.*/d' MANIFEST
