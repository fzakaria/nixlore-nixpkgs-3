From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libressl: do not set noexecstack on Darwin at all
Date: Sat, 10 Aug 2019 20:31:53 +0000
Message-ID: <66454.patch.c02b4a1cc8c7@nixpkgs.nixlore.dev>
In-Reply-To: <66454@nixpkgs.nixlore.dev>
References: <66454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66454/commits/c02b4a1cc8c718d4e6a1ef5fbb547388bb4636df
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not needed on Darwin. [1] Thanks Matthew for explaining this.

[1]: https://github.com/NixOS/nixpkgs/pull/66454#issuecomment-520970986
---
 pkgs/development/libraries/libressl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 32b58c736fb2..f30ead30b3bb 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -25,9 +25,11 @@ let
 
     # Ensure that the output libraries do not require an executable stack.
     # Without this, libcrypto would be built with the executable stack flag set.
-    # For Clang, the flag is '--noexecstack', for GCC it is '-z noexecstack'.
+    # For GCC the flag is '-z noexecstack'. Clang, which is used on Darwin,
+    # expects '--noexecstack'. Execstack is an ELF thing, so it is not needed
+    # on Darwin.
     NIX_LDFLAGS = if stdenv.isDarwin
-      then ["--noexecstack"]
+      then []
       else ["-z" "noexecstack"];
 
     enableParallelBuilding = true;
