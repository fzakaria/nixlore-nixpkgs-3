From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] mpfr: disable test for clang 9
Date: Mon, 13 Apr 2020 13:40:43 +0000
Message-ID: <85151.patch.7c89e43e1433@nixpkgs.nixlore.dev>
In-Reply-To: <85151@nixpkgs.nixlore.dev>
References: <85151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85151/commits/7c89e43e1433bf7bab4e14a94fb0ae52954ef01b
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug reported by upstream https://bugs.llvm.org/show_bug.cgi?id=43557
---
 pkgs/development/libraries/mpfr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
index ceba71ae06ae..d103aacdda91 100644
--- a/pkgs/development/libraries/mpfr/default.nix
+++ b/pkgs/development/libraries/mpfr/default.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
   # mpfr.h requires gmp.h
   propagatedBuildInputs = [ gmp ];
 
+  # Bug reported by upstream https://bugs.llvm.org/show_bug.cgi?id=43557
+  prePatch = stdenv.lib.optionalString stdenv.cc.isClang ''
+    rm tests/tcmp_ui.c
+  '';
+
   configureFlags =
     stdenv.lib.optional stdenv.hostPlatform.isSunOS "--disable-thread-safe" ++
     stdenv.lib.optional stdenv.hostPlatform.is64bit "--with-pic";
