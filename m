From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "glibc: fix build with newer bison"
Date: Tue, 29 Jan 2019 11:50:34 +0000
Message-ID: <54878.patch.444d0733325b@nixpkgs.nixlore.dev>
In-Reply-To: <54878@nixpkgs.nixlore.dev>
References: <54878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54878/commits/444d0733325b755d6d6ec315ff2d6a17c8b0e319
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit aa9821bbb9ce1085205eeb01bcfe3529617ed712.
---
 pkgs/development/libraries/glibc/common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index d8cc00738a9a..7e99a0c18d7d 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -105,9 +105,6 @@ stdenv.mkDerivation ({
       # nscd needs libgcc, and we don't want it dynamically linked
       # because we don't want it to depend on bootstrap-tools libs.
       echo "LDFLAGS-nscd += -static-libgcc" >> nscd/Makefile
-
-      # bison 3.3 is too strict
-      sed 's/^BISONFLAGS = --yacc /BISONFLAGS = --yacc -Wno-error=yacc /g' -i intl/Makefile
     '';
 
   configureFlags =
