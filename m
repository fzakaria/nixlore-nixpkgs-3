From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ghc binaries: fix eval
Date: Mon, 25 Dec 2017 17:21:16 +0000
Message-ID: <33054.patch.e4c05ae25aed@nixpkgs.nixlore.dev>
In-Reply-To: <33054@nixpkgs.nixlore.dev>
References: <33054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33054/commits/e4c05ae25aeda00259b86f3e9602745256daa234
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/6.10.2-binary.nix | 1 +
 pkgs/development/compilers/ghc/7.10.3-binary.nix | 1 +
 pkgs/development/compilers/ghc/7.8.4-binary.nix  | 1 +
 pkgs/development/compilers/ghc/8.2.1-binary.nix  | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/ghc/6.10.2-binary.nix b/pkgs/development/compilers/ghc/6.10.2-binary.nix
index 129bc8e89e85..fb2e1a2a2595 100644
--- a/pkgs/development/compilers/ghc/6.10.2-binary.nix
+++ b/pkgs/development/compilers/ghc/6.10.2-binary.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl, perl
 , libedit, ncurses5, gmp
+, enableIntegerSimple ? false
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/compilers/ghc/7.10.3-binary.nix b/pkgs/development/compilers/ghc/7.10.3-binary.nix
index 881e41708623..d52a8251a72f 100644
--- a/pkgs/development/compilers/ghc/7.10.3-binary.nix
+++ b/pkgs/development/compilers/ghc/7.10.3-binary.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl, perl
 , ncurses5, gmp, libiconv
+, enableIntegerSimple ? false
 }:
 
 let
diff --git a/pkgs/development/compilers/ghc/7.8.4-binary.nix b/pkgs/development/compilers/ghc/7.8.4-binary.nix
index 81fc1dc49ce8..dae7cfd4d9fa 100644
--- a/pkgs/development/compilers/ghc/7.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/7.8.4-binary.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl, perl
 , ncurses5, gmp, libiconv
+, enableIntegerSimple ? false
 }:
 
 let
diff --git a/pkgs/development/compilers/ghc/8.2.1-binary.nix b/pkgs/development/compilers/ghc/8.2.1-binary.nix
index 5f18e6543e1c..8148e483a41c 100644
--- a/pkgs/development/compilers/ghc/8.2.1-binary.nix
+++ b/pkgs/development/compilers/ghc/8.2.1-binary.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl, perl
 , ncurses5, gmp, libiconv
+, enableIntegerSimple ? false
 }:
 
 let
