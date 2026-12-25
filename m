From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simh: 3.12-2 -> 3.12-5
Date: Fri, 25 Dec 2026 19:46:38 +0000
Message-ID: <607353.patch.f8c8e5ef9c51@nixpkgs.nixlore.dev>
In-Reply-To: <607353@nixpkgs.nixlore.dev>
References: <607353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607353/commits/f8c8e5ef9c51655211448cf95e9366680d0c0d32
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/si/simh/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/si/simh/package.nix b/pkgs/by-name/si/simh/package.nix
index 9dae6580c41d..a59db5d9c5c8 100644
--- a/pkgs/by-name/si/simh/package.nix
+++ b/pkgs/by-name/si/simh/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchzip,
   SDL2,
   SDL2_ttf,
   libpcap,
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simh";
-  version = "3.12-2";
+  version = "3.12-5";
 
-  src = fetchFromGitHub {
-    owner = "simh";
-    repo = "simh";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-s8Hx8DKu/wDS9efL/722LQHIJrKSqNs+G4EYegLDp+s=";
+  src = fetchzip {
+    url = "https://simh.trailing-edge.com/sources/simhv${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }.zip";
+    hash = "sha256-Ack+Zj5H6Dc9OOqYtdk0pR449BiVuofrkD1B6ShHUnA=";
   };
 
   buildInputs = [
@@ -33,7 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
   # Workaround to build against upstream gcc-10 and clang-11.
   # Can be removed when next release contains
   #    https://github.com/simh/simh/issues/794
-  env.NIX_CFLAGS_COMPILE = toString [ "-fcommon" ];
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-fcommon"
+    # PDP11/pdp11_ch.c passes uint8 ** where const uint8 ** is expected
+    "-Wno-error=incompatible-pointer-types"
+  ];
 
   env.NIX_LDFLAGS = toString [
     "-lm"
