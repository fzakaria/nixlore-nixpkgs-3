From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skawarePackages: use prefixed pkg-config when cross-compiling
Date: Fri, 25 Dec 2026 15:54:27 +0000
Message-ID: <607270.patch.72259745dff4@nixpkgs.nixlore.dev>
In-Reply-To: <607270@nixpkgs.nixlore.dev>
References: <607270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607270/commits/72259745dff49c245d4cdaf5c94649ca80cf330f
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`build-skaware-package.nix` passed `--with-pkgconfig=pkg-config` and
`execline/default.nix` invoked bare `pkg-config` in `postInstall`, causing
cross builds to fail with `pkg-config: command not found`.

Use `${stdenv.cc.targetPrefix}pkg-config` in both places. On native builds
`targetPrefix` is empty, so native derivations are unchanged.
---
 pkgs/development/skaware-packages/build-skaware-package.nix | 2 +-
 pkgs/development/skaware-packages/execline/default.nix      | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 76ec796c5f7b..93535b60d5ee 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -90,7 +90,7 @@ lib.extendMkDerivation {
           "--with-sysdep-devurandom=yes"
           (if stdenv.hostPlatform.isDarwin then "--disable-shared" else "--enable-shared")
           # Use pkg-config
-          "--with-pkgconfig=pkg-config"
+          "--with-pkgconfig=${stdenv.cc.targetPrefix}pkg-config"
           "--enable-pkgconfig"
         ]
         # On Darwin, the target triplet from -dumpmachine includes version number,
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index 52a2902a3e2e..dce5f7d11501 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   skawarePackages,
   skalibs,
   execline,
@@ -70,10 +71,10 @@ skawarePackages.buildPackage {
       -Wall -Wpedantic \
       -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
       -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
-      $(pkg-config --cflags libskarnet) \
+      $(${stdenv.cc.targetPrefix}pkg-config --cflags libskarnet) \
       -o "$bin/bin/execlineb" \
       ${./execlineb-wrapper.c} \
-      $(pkg-config --libs libskarnet)
+      $(${stdenv.cc.targetPrefix}pkg-config --libs libskarnet)
   '';
 
   # Write an execline script.
