From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] medfile: nixfmt
Date: Sat, 21 Nov 2026 12:32:53 +0000
Message-ID: <591265.patch.4ace71d17a84@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4ace71d17a8415c8e9578909ce5c8931637a483b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/me/medfile/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/medfile/package.nix b/pkgs/by-name/me/medfile/package.nix
index eff07b768a4b..ab47c9e93b72 100644
--- a/pkgs/by-name/me/medfile/package.nix
+++ b/pkgs/by-name/me/medfile/package.nix
@@ -33,7 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream version check expects 1.14.x and breaks on 2.x even in compatibility mode despite working perfectly.
     substituteInPlace config/cmake_files/medMacros.cmake \
       --replace-fail 'IF (NOT HDF_VERSION_MAJOR_REF EQUAL 1 OR NOT HDF_VERSION_MINOR_REF EQUAL 14 OR NOT HDF_VERSION_RELEASE_REF GREATER_EQUAL 0)' 'IF (FALSE)'
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Some medfile test files #define _a, which
     # breaks system header files that use _a as a function parameter
     substituteInPlace tests/c/*.c \
