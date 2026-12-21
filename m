From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arcanist: 0-unstable-2026-07-19 -> 2026.27
Date: Mon, 21 Dec 2026 15:49:42 +0000
Message-ID: <605591.patch.7166d996df3c@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591/commits/7166d996df3c80e8c1702e1af8d22abb1f0325a1
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use tagged releases
* Use the main repository instead of the mirror
---
 pkgs/by-name/ar/arcanist/package.nix | 28 ++++++++++------------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index d3bd78363c3b..0e58cbb73624 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -1,7 +1,7 @@
 {
   bison,
   cacert,
-  fetchFromGitHub,
+  fetchgit,
   flex,
   php,
   lib,
@@ -26,17 +26,14 @@ let
   '';
 
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "arcanist";
-  version = "0-unstable-2026-07-19";
-
-  # The phorgeit fork is the maintained continuation of the upstream
-  # (archived) phacility/arcanist.
-  src = fetchFromGitHub {
-    owner = "phorgeit";
-    repo = "arcanist";
-    rev = "b084cd508f587aaa2ed6fef5e2cee163b4bdd259";
-    hash = "sha256-8QxRCYF4gnuuOBO2lZm9bbfj0ApeqUobPy/MXfhH8zE=";
+  version = "2026.27";
+
+  src = fetchgit {
+    url = "https://we.phorgee.it/source/arcanist.git";
+    tag = finalAttrs.version;
+    hash = "sha256-6W6JXvWP8r75tLkD2zY/0CqGxoPyVciT5SuGh78BQg8=";
   };
 
   patches = [
@@ -57,11 +54,6 @@ stdenv.mkDerivation {
     php
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
-    substituteInPlace support/xhpast/Makefile \
-      --replace-fail "-minline-all-stringops" ""
-  '';
-
   makeFlags = [
     "-C"
     "support/xhpast"
@@ -100,9 +92,9 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Command line interface to Phorge and Phabricator";
-    homepage = "https://we.phorge.it/";
+    homepage = "https://phorge.it/";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     mainProgram = "arc";
   };
-}
+})
