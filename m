From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: add pkgsStatic override
Date: Sun, 04 Aug 2019 21:57:11 +0000
Message-ID: <65989.patch.788cf5a0f628@nixpkgs.nixlore.dev>
In-Reply-To: <65989@nixpkgs.nixlore.dev>
References: <65989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65989/commits/788cf5a0f628bb331540997f914b3f6731e46bb4
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boehm-gc/default.nix | 7 +++++--
 pkgs/top-level/static.nix                       | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index a241b42e1878..136e1aff4e40 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -1,5 +1,7 @@
 { lib, stdenv, fetchurl
 , enableLargeConfig ? false # doc: https://github.com/ivmai/bdwgc/blob/v7.6.6/doc/README.macros#L179
+, enableShared ? true
+, enableStatic ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   outputs = [ "out" "dev" "doc" ];
-  separateDebugInfo = stdenv.isLinux;
+  separateDebugInfo = stdenv.isLinux && stdenv.hostPlatform.libc != "musl";
 
   preConfigure = stdenv.lib.optionalString (stdenv.hostPlatform.libc == "musl") ''
     export NIX_CFLAGS_COMPILE+=" -D_GNU_SOURCE -DUSE_MMAP -DHAVE_DL_ITERATE_PHDR"
@@ -28,7 +30,8 @@ stdenv.mkDerivation rec {
   configureFlags =
     [ "--enable-cplusplus" "--with-libatomic-ops=none" ]
     ++ lib.optional enableLargeConfig "--enable-large-config"
-    ++ lib.optional (stdenv.hostPlatform.libc == "musl") "--disable-static";
+    ++ lib.optional (!enableShared) "--disable-shared"
+    ++ lib.optional enableStatic "--enable-static";
 
   doCheck = true; # not cross;
 
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 476ad9de3e95..f4d716f21b90 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -60,6 +60,11 @@ in {
       haskellStaticAdapter;
   };
 
+  boehmgc = super.boehmgc.override {
+    enableShared = false;
+    enableStatic = true;
+  };
+
   ncurses = super.ncurses.override {
     enableStatic = true;
   };
