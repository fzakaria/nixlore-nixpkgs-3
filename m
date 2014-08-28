From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Cleanup legacy settings in stdenvLinux
Date: Thu, 28 Aug 2014 16:43:39 +0000
Message-ID: <3833.patch.5583ab9a85d4@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833/commits/5583ab9a85d4b1315dbad962ecdd46daa9f1f87b
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a mass rebuild, because it changes the hashes of
stdenvLinux, as it enable tests for coreutils.
---
 pkgs/stdenv/linux/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 1761ddbdaf88..a8febd43567b 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -217,7 +217,6 @@ rec {
       mpc = pkgs.mpc.override { stdenv = pkgs.makeStaticLibraries pkgs.stdenv; };
       isl = pkgs.isl.override { stdenv = pkgs.makeStaticLibraries pkgs.stdenv; };
       cloog = pkgs.cloog.override { stdenv = pkgs.makeStaticLibraries pkgs.stdenv; };
-      ppl = pkgs.ppl.override { stdenv = pkgs.makeStaticLibraries pkgs.stdenv; };
       gccPlain = pkgs.gcc.gcc;
     };
     extraPath = [ stage2.pkgs.paxctl ];
@@ -238,14 +237,6 @@ rec {
       # then if we already have a zlib we want to use that for the
       # other purposes (binutils and top-level pkgs) too.
       inherit (stage3.pkgs) gettext gnum4 gmp perl glibc zlib;
-
-      # Accidental historical garbage
-      #
-      # TODO(errge): this historical mistake accidentally disables
-      # tests for the production coreutils, we definitely don't want
-      # that, so fix this in another commit!  (But will change drv and
-      # out hashes.)
-      coreutils = pkgs.coreutils.override { stdenv = stage4.stdenv.override { extraAttrs = { inherit platform; }; }; };
     };
   };
 
@@ -282,7 +273,7 @@ rec {
       libc = stage4.pkgs.glibc;
       inherit (stage4.pkgs) binutils coreutils;
       name = "";
-      stdenv = stage0.stdenv; # TODO(errge): legacy
+      stdenv = stage4.stdenv;
     };
 
     inherit (stage4.stdenv) fetchurlBoot;
