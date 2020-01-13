From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: fix cross with gcc9
Date: Mon, 13 Jan 2020 15:41:58 +0000
Message-ID: <77628.patch.2b1b9b31d7ad@nixpkgs.nixlore.dev>
In-Reply-To: <77628@nixpkgs.nixlore.dev>
References: <77628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77628/commits/2b1b9b31d7ad2560ab0feb82d4838710b56a405c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added -Wno-error flags for new warnings in GCC 9.
---
 pkgs/development/libraries/glibc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 1a17595a1a32..a4de2464e806 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -49,7 +49,9 @@ callPackage ./common.nix { inherit stdenv; } {
       ++ stdenv.lib.optional stdenv.hostPlatform.isMusl "pie";
 
     NIX_CFLAGS_COMPILE = stdenv.lib.concatStringsSep " "
-      (if !stdenv.hostPlatform.isMusl
+      (stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
+        [ "-Wno-error=missing-attributes" "-Wno-error=array-bounds" ]
+      ++ (if !stdenv.hostPlatform.isMusl
         # TODO: This (returning a string or `null`, instead of a list) is to
         #       not trigger a mass rebuild due to the introduction of the
         #       musl-specific flags below.
@@ -62,7 +64,7 @@ callPackage ./common.nix { inherit stdenv; } {
             # Fix -Werror build failure when building glibc with musl with GCC >= 8, see:
             # https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-544307798
             (stdenv.lib.optional stdenv.hostPlatform.isMusl "-Wno-error=attribute-alias")
-          ]));
+          ])));
 
     # When building glibc from bootstrap-tools, we need libgcc_s at RPATH for
     # any program we run, because the gcc will have been placed at a new
