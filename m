From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leancrypto: fix cross compilation
Date: Thu, 24 Dec 2026 21:07:11 +0000
Message-ID: <607043.patch.60ba59854773@nixpkgs.nixlore.dev>
In-Reply-To: <607043@nixpkgs.nixlore.dev>
References: <607043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607043/commits/60ba598547734185e98c3d1dbcaacd347801a0f2
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leancrypto/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index c3a6f87baaee..46aff3c8c94f 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   fetchpatch,
   meson,
@@ -72,6 +73,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  # meson needs a build platform compiler for the FIPS integrity hasher
+  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    buildPackages.stdenv.cc
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
