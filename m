From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] revert `isi[345]86`, remove dead code
Date: Fri, 21 Dec 2018 16:56:44 +0000
Message-ID: <52634.patch.33f4c983ed88@nixpkgs.nixlore.dev>
In-Reply-To: <52634@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634/commits/33f4c983ed88707dbe8638f916738acfd2888857
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove changes to dead code in `doubles.nix` and `for-meta.nix`.
- Remove `isi[345]86` predicates since other cpu families don't have specific model predicates.
---
 lib/systems/doubles.nix         | 9 +--------
 lib/systems/for-meta.nix        | 4 ----
 lib/systems/inspect.nix         | 3 ---
 pkgs/stdenv/generic/default.nix | 2 +-
 4 files changed, 2 insertions(+), 16 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 6e8fe3464b04..58677c0bdd90 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -12,14 +12,11 @@ let
     "mipsel-linux"
 
     "i686-cygwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-openbsd"
-    "i586-cygwin" "i586-freebsd" "i586-linux" "i586-netbsd" "i586-openbsd"
-    "i486-cygwin" "i486-freebsd" "i486-linux" "i486-netbsd" "i486-openbsd"
-    "i386-cygwin" "i386-freebsd" "i386-linux" "i386-netbsd" "i386-openbsd"
 
     "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux"
     "x86_64-netbsd" "x86_64-openbsd" "x86_64-solaris"
 
-    "x86_64-windows" "i686-windows" "i586-windows"
+    "x86_64-windows" "i686-windows"
   ];
 
   allParsed = map parse.mkSystemFromString all;
@@ -34,11 +31,7 @@ in rec {
   arm     = filterDoubles predicates.isAarch32;
   aarch64 = filterDoubles predicates.isAarch64;
   x86     = filterDoubles predicates.isx86;
-  i386    = filterDoubles predicates.isi386;
-  i486    = filterDoubles predicates.isi486;
-  i586    = filterDoubles predicates.isi586;
   i686    = filterDoubles predicates.isi686;
-  x86_32  = filterDoubles predicates.isx86_32;
   x86_64  = filterDoubles predicates.isx86_64;
   mips    = filterDoubles predicates.isMips;
 
diff --git a/lib/systems/for-meta.nix b/lib/systems/for-meta.nix
index 35de08846fab..51fb6ae760d1 100644
--- a/lib/systems/for-meta.nix
+++ b/lib/systems/for-meta.nix
@@ -12,11 +12,7 @@ in rec {
   arm     = [ patterns.isAarch32 ];
   aarch64 = [ patterns.isAarch64 ];
   x86     = [ patterns.isx86 ];
-  i386    = [ patterns.isi386 ];
-  i486    = [ patterns.isi486 ];
-  i586    = [ patterns.isi586 ];
   i686    = [ patterns.isi686 ];
-  x86_32  = [ patterns.isx86_32 ];
   x86_64  = [ patterns.isx86_64 ];
   mips    = [ patterns.isMips ];
   riscv   = [ patterns.isRiscV ];
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 21e798fb2226..e35e7b4a1ec7 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -8,9 +8,6 @@ let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis
 
 rec {
   patterns = rec {
-    isi386         = { cpu = cpuTypes.i386; };
-    isi486         = { cpu = cpuTypes.i486; };
-    isi586         = { cpu = cpuTypes.i586; };
     isi686         = { cpu = cpuTypes.i686; };
     isx86_32       = { cpu = { family = "x86"; bits = 32; }; };
     isx86_64       = { cpu = { family = "x86"; bits = 64; }; };
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 921b5aa862c2..6b492f5d09e7 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -122,7 +122,7 @@ let
       # Utility flags to test the type of platform.
       inherit (hostPlatform)
         isDarwin isLinux isSunOS isCygwin isFreeBSD isOpenBSD
-        isi386 isi486 isi586 isi686 isx86_32 isx86_64
+        isi686 isx86_32 isx86_64
         is32bit is64bit
         isAarch32 isAarch64 isMips isBigEndian;
       isArm = lib.warn
