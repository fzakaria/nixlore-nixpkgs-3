From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua: allow static build
Date: Wed, 18 Dec 2019 21:34:41 +0000
Message-ID: <75901.patch.b27b929d1757@nixpkgs.nixlore.dev>
In-Reply-To: <75901@nixpkgs.nixlore.dev>
References: <75901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75901/commits/b27b929d1757fe0aea8192b01646122b9291460e
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/default.nix            | 33 +++++++++++++------
 .../interpreters/lua-5/interpreter.nix        | 11 ++++++-
 pkgs/top-level/static.nix                     | 20 ++++++++---
 3 files changed, 49 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 7e79ff8f117a..60742e45a9fc 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -15,45 +15,58 @@ let
 
 in rec {
 
-  lua5_3 = callPackage ./interpreter.nix {
+  lua5_3 = (callPackage ./interpreter.nix {
     sourceVersion = { major = "5"; minor = "3"; patch = "5"; };
     hash = "0c2eed3f960446e1a3e4b9a1ca2f3ff893b6ce41942cf54d5dd59ab4b3b058ac";
     patches =
       lib.optionals stdenv.isDarwin [ ./5.2.darwin.patch ] ++ [
         ./CVE-2019-6706.patch
       ];
-    postConfigure = lib.optionalString (!stdenv.isDarwin) ''
+  }).overrideAttrs (oldAttrs: rec {
+    postConfigure = lib.optionalString (!stdenv.isDarwin && oldAttrs.passthru.sharedEnabled) ''
       cat ${./lua-5.3-dso.make} >> src/Makefile
       sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
     '';
 
-    postBuild = stdenv.lib.optionalString (!stdenv.isDarwin) ''
+    postBuild = stdenv.lib.optionalString (!stdenv.isDarwin && oldAttrs.passthru.sharedEnabled) ''
       ( cd src; make $makeFlags "''${makeFlagsArray[@]}" liblua.so )
     '';
-  };
+  });
 
   lua5_3_compat = lua5_3.override({
     compat = true;
   });
 
 
-  lua5_2 = callPackage ./interpreter.nix {
+  lua5_2 = (callPackage ./interpreter.nix {
     sourceVersion = { major = "5"; minor = "2"; patch = "4"; };
     hash = "0jwznq0l8qg9wh5grwg07b5cy3lzngvl5m2nl1ikp6vqssmf9qmr";
-    patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else [ dsoPatch52 ];
-  };
+  }).overrideAttrs (oldAttrs: rec {
+    patches =
+      if stdenv.isDarwin then
+        [ ./5.2.darwin.patch ]
+      else if oldAttrs.passthru.sharedEnabled then
+        [ dsoPatch52 ]
+      else [ ];
+  });
 
   lua5_2_compat = lua5_2.override({
     compat = true;
   });
 
 
-  lua5_1 = callPackage ./interpreter.nix {
+  lua5_1 = (callPackage ./interpreter.nix {
     sourceVersion = { major = "5"; minor = "1"; patch = "5"; };
     hash = "2640fc56a795f29d28ef15e13c34a47e223960b0240e8cb0a82d9b0738695333";
-    patches = (if stdenv.isDarwin then [ ./5.1.darwin.patch ] else [ dsoPatch51 ])
+  }).overrideAttrs (oldAttrs: rec {
+    patches =
+      (if stdenv.isDarwin then
+        [ ./5.1.darwin.patch ]
+      else if oldAttrs.passthru.sharedEnabled then
+        [ dsoPatch51 ]
+      else [ ])
       ++ [ ./CVE-2014-5461.patch ];
-  };
+  });
 
   luajit_2_0 = import ../luajit/2.0.nix {
     self = luajit_2_0;
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index fb0021cb709a..f9dd818f8cc9 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, readline
 , compat ? false
+, enableShared ? true # the static lib is always built
 , callPackage
 , packageOverrides ? (self: super: {})
 , sourceVersion
@@ -43,6 +44,12 @@ self = stdenv.mkDerivation rec {
   ]) ++ (if stdenv.buildPlatform != stdenv.hostPlatform then [
     "CC=${stdenv.hostPlatform.config}-gcc"
     "RANLIB=${stdenv.hostPlatform.config}-ranlib"
+  ] else [
+  ]) ++ (if (!enableShared) then [
+    # Lua links with readline wich depends on ncurses. For some reason when
+    # building pkgsStatic.lua it fails because symbols from ncurses are not
+    # found. Adding ncurses here fixes the problem.
+    "MYLIBS=-lncurses"
   ] else [])
   ;
 
@@ -53,7 +60,8 @@ self = stdenv.mkDerivation rec {
     makeFlagsArray+=(${stdenv.lib.optionalString stdenv.isDarwin "CC=\"$CC\""}${stdenv.lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) " 'AR=${stdenv.hostPlatform.config}-ar rcu'"})
 
     installFlagsArray=( TO_BIN="lua luac" INSTALL_DATA='cp -d' \
-      TO_LIB="${if stdenv.isDarwin then "liblua.${version}.dylib" else "liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}"}" )
+      TO_LIB="${if stdenv.isDarwin then "liblua.${version}.dylib"
+                else "liblua.a" + (if enableShared then " liblua.so liblua.so.${luaversion} liblua.so.${version}" else "")}" )
 
     runHook postConfigure
   '';
@@ -94,6 +102,7 @@ self = stdenv.mkDerivation rec {
     withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
     pkgs = luaPackages;
     interpreter = "${self}/bin/lua";
+    sharedEnabled = enableShared;
   };
 
   meta = {
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 687086b6ed3b..e4e6d40cb3b7 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -55,7 +55,7 @@ self: super: let
   removeUnknownConfigureFlags = f: with self.lib;
     remove "--disable-shared"
     (remove "--enable-static" f);
-  
+
   ocamlFixPackage = b:
     b.overrideAttrs (o: {
       configurePlatforms = [ ];
@@ -63,7 +63,7 @@ self: super: let
       buildInputs = o.buildInputs ++ o.nativeBuildInputs or [ ];
       propagatedNativeBuildInputs = o.propagatedBuildInputs or [ ];
     });
-  
+
   ocamlStaticAdapter = _: super:
     self.lib.mapAttrs
       (_: p: if p ? overrideAttrs then ocamlFixPackage p else p)
@@ -124,6 +124,18 @@ in {
     # it doesn’t like the --disable-shared flag
     stdenv = super.stdenv;
   };
+  lua = super.lua.override {
+    enableShared = false;
+  };
+  lua5_1 = super.lua5_1.override {
+    enableShared = false;
+  };
+  lua5_2 = super.lua5_2.override {
+    enableShared = false;
+  };
+  lua5_3 = super.lua5_3.override {
+    enableShared = false;
+  };
   xz = super.xz.override {
     enableStatic = true;
   };
@@ -209,7 +221,7 @@ in {
   kmod = super.kmod.override {
     withStatic = true;
   };
-  
+
   curl = super.curl.override {
     # a very sad story: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039
     gssSupport = false;
@@ -241,6 +253,6 @@ in {
   ocaml-ng = self.lib.mapAttrs (_: set:
     if set ? overrideScope' then set.overrideScope' ocamlStaticAdapter else set
   ) super.ocaml-ng;
-  
+
   python27 = super.python27.override { static = true; };
 }
