From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Updated license description.
Date: Thu, 19 Oct 2017 07:32:40 +0000
Message-ID: <30571.patch.900b18cf61ce@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571/commits/900b18cf61cec5f051606a42ed0e0920cb6d3f5b
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in previous feedback, the license is found at the start of
the modex.c source file:

    /* Copyright (c) 2000-2003 by Lucent Technologies - Bell Laboratories     */
    /* All Rights Reserved.  This software is for educational purposes only.  */
    /* Permission is given to distribute this code provided that this intro-  */
    /* ductory message is not removed and no monies are exchanged.            */
    /* No guarantee is expressed or implied by the distribution of this code. */
    /* Software written by Gerard J. Holzmann based on the public domain      */
    /* ANSI-C parser Ctree Version 0.14 from Shaun Flisakowski                */
    /* Extensions (c) 2004-2014 by Caltech/JPL Pasadena, CA 91109             */

This does not conform to any SPDX-identified license or other common
license description (and unfortunately is only visible after unpacking
the tarball).  It does require that no monies are exchanged, but this
doesn't preclude redistribution via a Nixpkgs channel as I understand
it per https://nixos.org/nixpkgs/manual/#sec-meta-license, so this is
identified as a free license.
---
 pkgs/development/tools/analysis/modex/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
index d78c836db4c5..556450a4eab4 100644
--- a/pkgs/development/tools/analysis/modex/default.nix
+++ b/pkgs/development/tools/analysis/modex/default.nix
@@ -34,7 +34,11 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Mechanical extraction of verification models from implementation level C code for spin";
     platforms = stdenv.lib.platforms.all;
-    license = stdenv.lib.licenses.free;
+    license = {
+      fullName = "Educational, notice must be maintained, non-monetizable";
+      location = "tarball extracted $sourceRoot/modex.c";
+      free = true;
+    };
     homepage = "http://spinroot.com/modex";
     maintainers = [ stdenv.lib.maintainers.kquick ];
   };
