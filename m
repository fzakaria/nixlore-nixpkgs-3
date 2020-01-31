From: "Thibault Gagnaux" <thibault@gagnaux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "r-modules/generic-builder: Add missing iconv library to fix build of r-modules on darwin"
Date: Fri, 31 Jan 2020 18:45:45 +0000
Message-ID: <78965.patch.610d6ff8f8bc@nixpkgs.nixlore.dev>
In-Reply-To: <78965@nixpkgs.nixlore.dev>
References: <78965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78965/commits/610d6ff8f8bca0e2076cc9a9f3182793a10a815e
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c58985b98cf00d1ebd2a0a642a1c4e5e7c6ca7d9.
---
 pkgs/development/r-modules/generic-builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index a281337cfd0a..76bf29abc17c 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -1,11 +1,11 @@
-{ stdenv, R, libcxx, xvfb_run, utillinux, Cocoa, Foundation, gettext, gfortran, libiconv }:
+{ stdenv, R, libcxx, xvfb_run, utillinux, Cocoa, Foundation, gettext, gfortran }:
 
 { name, buildInputs ? [], requireX ? false, ... } @ attrs:
 
 stdenv.mkDerivation ({
   buildInputs = buildInputs ++ [R gettext] ++
                 stdenv.lib.optionals requireX [utillinux xvfb_run] ++
-                stdenv.lib.optionals stdenv.isDarwin [Cocoa Foundation gfortran libiconv];
+                stdenv.lib.optionals stdenv.isDarwin [Cocoa Foundation gfortran];
 
   NIX_CFLAGS_COMPILE =
     stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
