From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] revert maintainer and classy patch
Date: Fri, 16 Feb 2018 14:07:53 +0000
Message-ID: <35039.patch.4e2c848e949f@nixpkgs.nixlore.dev>
In-Reply-To: <35039@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039/commits/4e2c848e949fd807bc80986d4eefcfa6d03196b0
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/z88dk/Makefile.patch | 4 ++--
 pkgs/development/compilers/z88dk/default.nix    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
index 2f42579fa7a3..99a1f1eea03b 100644
--- a/pkgs/development/compilers/z88dk/Makefile.patch
+++ b/pkgs/development/compilers/z88dk/Makefile.patch
@@ -1,5 +1,5 @@
---- joachifm-rtfm/Makefile	1970-01-01 01:00:01.000000000 +0100
-+++ joachifm/Makefile	2018-02-16 13:28:44.979280387 +0100
+--- z88dk.orig/Makefile	1970-01-01 01:00:01.000000000 +0100
++++ z88dk/Makefile	2018-02-16 13:28:44.979280387 +0100
 @@ -8,32 +8,32 @@
  # ---> Configurable parameters are below his point
  prefix ?= /usr/local
diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
index 2cb64d5c22b1..df6e5653944d 100644
--- a/pkgs/development/compilers/z88dk/default.nix
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     homepage    = https://www.z88dk.org;
     description = "z80 Development Kit";
     license     = "Clarified-Artistic";
-    maintainers = [ maintainers.bignaux ];
+    maintainers = [ maintainers.genesis ];
     platforms = platforms.linux;
   };
 
