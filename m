From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: fix perl522 build
Date: Mon, 01 May 2017 12:37:44 +0000
Message-ID: <25384.patch.914dcd81e1d3@nixpkgs.nixlore.dev>
In-Reply-To: <25384@nixpkgs.nixlore.dev>
References: <25384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25384/commits/914dcd81e1d39cfb30821d6cc3aa78e229f0c7de
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 3fe04e6bde2e..88584269b334 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -19,7 +19,7 @@ let
   libc = if stdenv.cc.libc or null != null then stdenv.cc.libc else "/usr";
   libcInc = lib.getDev libc;
   libcLib = lib.getLib libc;
-  common = { version, sha256 }: stdenv.mkDerivation rec {
+  common = { version, sha256, extraPatches ? [] }: stdenv.mkDerivation rec {
     name = "perl-${version}";
 
     src = fetchurlBoot {
@@ -36,7 +36,8 @@ let
         ./no-sys-dirs.patch
       ]
       ++ optional stdenv.isSunOS ./ld-shared.patch
-      ++ optional stdenv.isDarwin [ ./cpp-precomp.patch ./sw_vers.patch ];
+      ++ optional stdenv.isDarwin [ ./cpp-precomp.patch ]
+      ++ extraPatches;
 
     postPatch = ''
       pwd="$(type -P pwd)"
@@ -131,6 +132,7 @@ in rec {
   perl524 = common {
     version = "5.24.1";
     sha256 = "1bqqb5ghfj4486nqr77kgsd8aff6a289jy7n2cdkznwvn34qbhg6";
+    extraPatches = optional stdenv.isDarwin [ ./sw_vers.patch ];
   };
 
 }
