From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixup
Date: Sat, 20 Apr 2019 08:11:01 +0000
Message-ID: <59919.patch.7516b7060d7f@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919/commits/7516b7060d7ff98b2c8aebe2b6537deb9354fa9f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/default.nix            |  3 +-
 .../interpreters/lua-5/interpreter.nix        | 45 +------------------
 2 files changed, 3 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 7bf749ecf651..cdbec337fede 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -29,9 +29,10 @@ in rec {
       sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
     '';
 
+    # a grep a
     postBuild = stdenv.lib.optionalString (!stdenv.isDarwin) ''
       set -x
-      ( cd src; make liblua.so $makeFlags "''${makeFlagsArray[@]}" )
+      ( cd src; make $makeFlags "''${makeFlagsArray[@]}" liblua.so )
       set +x
     '';
   });
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index 46149bd589d2..b91630f1e2c5 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -1,14 +1,12 @@
 { stdenv, fetchurl, readline
 , compat ? false
 , callPackage
-# , self
 # TODO remove ?
 , packageOverrides ? (self: super: {})
 , sourceVersion
-# for noa sha256, then use SRI https://github.com/NixOS/nixpkgs/pull/59215#discussion_r274783187
+# for now sha256, then use SRI https://github.com/NixOS/nixpkgs/pull/59215#discussion_r274783187
 , hash
 , patches ? []
-# , passthru
 }:
 let
 luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
@@ -31,17 +29,6 @@ self = stdenv.mkDerivation rec {
 
   inherit patches;
 
-  # installFlagsArray= [
-  #   ''TO_BIN="lua luac"''
-  #   ''INSTALL_DATA="cp -d"''
-  # ] ++ (if stdenv.isDarwin then [
-  #   ''TO_LIB="liblua.${version}.dylib"''
-  # ] else [
-  #     # from lua5.1
- # # TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.5.1 liblua.so.5.1.5" INSTALL_DATA='cp -d'
-  #   ''TO_LIB="liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}"''
-  # ]);
-
   makeFlags = [
     "INSTALL_TOP=${placeholder "out"}"
     "INSTALL_MAN=${placeholder "out"}/share/man/man1"
@@ -54,20 +41,11 @@ self = stdenv.mkDerivation rec {
   ] else [
     "PLAT=linux"
   ])
-  ++ stdenv.lib.optional compat " -DLUA_COMPAT_ALL"
   ;
 
-  # TODO for lua 5.3, add dso ?
-  # cat ${./lua-5.3-dso.make} >> src/Makefile
-  # TODO fix the cmakeFlags for darwin
-  # TODO AR only for 5.1
-  # AR="$AR q" RANLIB="$RANLIB"
-  #
   configurePhase = ''
     runHook preConfigure
 
-    echo "Current makeFlagsArray"
-    echo "''${makeFlagsArray[@]}"
     makeFlagsArray+=(CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" )
 
     installFlagsArray=( TO_BIN="lua luac" INSTALL_DATA='cp -d' \
@@ -76,25 +54,6 @@ self = stdenv.mkDerivation rec {
     runHook postConfigure
   '';
 
-  # configurePhase =
-  #   if stdenv.isDarwin
-  #   then ''
-  #   makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version}  CC="$CC" )
-  #   installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.${version}.dylib" INSTALL_DATA='cp -d' )
-  # '' else ''
-  #   makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB" )
-  #   cat ${./lua-5.3-dso.make} >> src/Makefile
-  #   sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
-  # '';
-
-  # why is it escaped here ?!
-# make liblua.so 'INSTALL_TOP=/nix/store/2cay7167vh4f3dk0kz8hdjsafz4b8w26-lua-5.3.5 INSTALL_MAN=/nix/store/2cay7167vh4f3dk0kz8hdjsafz4b8w26-lua-5.3.5/share/man/man1 R=5.3.5 LDFLAGS="-fPIC" V=5.3 PLAT=linux CFLAGS=-DLUA_USE_LINUX -O2 -fPIC'
-  postBuild = stdenv.lib.optionalString (!stdenv.isDarwin) ''
-    set -x
-    ( cd src; make liblua.so $makeFlags "''${makeFlagsArray[@]}" )
-    set +x
-  '';
-
   postInstall = ''
     mkdir -p "$out/share/doc/lua" "$out/lib/pkgconfig"
     mv "doc/"*.{gif,png,css,html} "$out/share/doc/lua/"
@@ -130,8 +89,6 @@ self = stdenv.mkDerivation rec {
     interpreter = "${self}/bin/lua";
   };
 
-  # inherit passthru;
-
   meta = {
     homepage = http://www.lua.org;
     description = "Powerful, fast, lightweight, embeddable scripting language";
