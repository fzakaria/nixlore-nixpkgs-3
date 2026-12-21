From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arcanist: 0-unstable-2026-07-19 -> 2026.27
Date: Mon, 21 Dec 2026 15:49:42 +0000
Message-ID: <605591.patch.bc3dd818a279@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591/commits/bc3dd818a279768eed6712cc3bc0a25e28d0fa64
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use tagged releases
* Use the main repository instead of the mirror
---
 pkgs/by-name/ar/arcanist/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index d3bd78363c3b..e29e784323b8 100644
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
@@ -26,17 +26,16 @@ let
   '';
 
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "arcanist";
-  version = "0-unstable-2026-07-19";
+  version = "2026.27";
 
   # The phorgeit fork is the maintained continuation of the upstream
   # (archived) phacility/arcanist.
-  src = fetchFromGitHub {
-    owner = "phorgeit";
-    repo = "arcanist";
-    rev = "b084cd508f587aaa2ed6fef5e2cee163b4bdd259";
-    hash = "sha256-8QxRCYF4gnuuOBO2lZm9bbfj0ApeqUobPy/MXfhH8zE=";
+  src = fetchgit {
+    url = "https://we.phorgee.it/source/arcanist.git";
+    tag = finalAttrs.version;
+    hash = "sha256-6W6JXvWP8r75tLkD2zY/0CqGxoPyVciT5SuGh78BQg8=";
   };
 
   patches = [
@@ -57,11 +56,6 @@ stdenv.mkDerivation {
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
@@ -105,4 +99,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "arc";
   };
-}
+})
