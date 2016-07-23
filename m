From: "Proglodyte" <proglodyte23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v8: fix 4.5.107 build
Date: Sat, 23 Jul 2016 07:51:17 +0000
Message-ID: <17199.patch.16bd51fc0d7d@nixpkgs.nixlore.dev>
In-Reply-To: <17199@nixpkgs.nixlore.dev>
References: <17199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17199/commits/16bd51fc0d7ddec1039ea7fe4a3f737f4b06b08b
X-GitHub-Login: proglodyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to #14272, but fixes 4.5 build rather than generic.
- Ignores errors due to strict-overflow warnings
- Strips clang-only '-Wno-format-pedantic' flag out since this build
  uses gcc
---
 lib/maintainers.nix                   | 1 +
 pkgs/development/libraries/v8/4.5.nix | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 1684b02d888b..3c367b7d30df 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -312,6 +312,7 @@
   pmiddend = "Philipp Middendorf <pmidden@secure.mailbox.org>";
   prikhi = "Pavan Rikhi <pavan.rikhi@gmail.com>";
   profpatsch = "Profpatsch <mail@profpatsch.de>";
+  proglodyte = "Proglodyte <proglodyte23@gmail.com>";
   pshendry = "Paul Hendry <paul@pshendry.com>";
   psibi = "Sibi <sibi@psibi.in>";
   pSub = "Pascal Wittmann <mail@pascal-wittmann.de>";
diff --git a/pkgs/development/libraries/v8/4.5.nix b/pkgs/development/libraries/v8/4.5.nix
index 065b656147d0..655ccf1ccf38 100644
--- a/pkgs/development/libraries/v8/4.5.nix
+++ b/pkgs/development/libraries/v8/4.5.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
     sed -i 's,#!/usr/bin/env python,#!${python}/bin/python,' build/gyp_v8
     sed -i 's,/bin/echo,${coreutils}/bin/echo,' build/standalone.gypi
     sed -i '/CR_CLANG_REVISION/ d' build/standalone.gypi
+    sed -i 's/-Wno-format-pedantic//g' build/standalone.gypi
   '';
 
   configurePhase = ''
@@ -104,6 +105,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which ];
   buildInputs = [ readline python icu patchelf ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-error=strict-overflow";
+
   buildFlags = [
     "LINK=g++"
     "-C out"
@@ -135,7 +138,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Google's open source JavaScript engine";
-    maintainers = with maintainers; [ cstrahan ];
+    maintainers = with maintainers; [ cstrahan proglodyte ];
     platforms = platforms.linux;
     license = licenses.bsd3;
   };
