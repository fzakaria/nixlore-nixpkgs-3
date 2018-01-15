From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] WIP
Date: Mon, 15 Jan 2018 15:53:05 +0000
Message-ID: <33903.patch.417cbf570024@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/417cbf5700248f83a50b15844686046d34a99de0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix   |  7 ++++++-
 pkgs/development/interpreters/lua-5/5.1.nix    |  9 ++-------
 pkgs/development/interpreters/lua-5/5.2.nix    | 10 +++++-----
 pkgs/development/interpreters/lua-5/5.3.nix    | 18 ++++++------------
 .../lua-modules/generic/default.nix            |  6 +++---
 pkgs/top-level/all-packages.nix                |  1 +
 pkgs/top-level/lua-packages.nix                |  3 ++-
 7 files changed, 25 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 97c7b6f6a4fe..2ebc86b76240 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -43,7 +43,6 @@ in
       neovimLuaEnv
     ] ++ optional withJemalloc jemalloc
       ++ optional stdenv.isDarwin libiconv
-      ++ lualibs
       ++ optionals doCheck [ glibcLocales procps ]
     ;
 
@@ -66,6 +65,7 @@ in
     cmakeFlags = [
       "-DLUA_PRG=${neovimLuaEnv}/bin/lua"
       "-DGPERF_PRG=${gperf}/bin/gperf"
+      "-DUNIBILIUM_LIBRARY=${unibilium}/lib/libunibilium${stdenv.targetPlatform.extensions.sharedLibrary}"
     ]
     # for now don't support luajit
     ++ optional (true) "-DPREFER_LUA=ON"
@@ -88,6 +88,11 @@ in
                 $out/bin/nvim
     '';
 
+    # export PATH=$PWD/build/bin:${PATH}
+    shellHook=''
+      export VIMRUNTIME=$PWD/runtime
+    '';
+
     meta = {
       description = "Vim text editor fork focused on extensibility and agility";
       longDescription = ''
diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
index c638a6e9ac79..31032d0a327b 100644
--- a/pkgs/development/interpreters/lua-5/5.1.nix
+++ b/pkgs/development/interpreters/lua-5/5.1.nix
@@ -15,13 +15,8 @@ let
 in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
-  majorVersion = "5.1";
-  version = "${majorVersion}.5";
-
-  # helper functions for dealing with LUA_PATH and LUA_CPATH
-  LuaPathSearchPaths    = getLuaPath majorVersion;
-  LuaCPathSearchPaths   = getLuaCPath majorVersion;
-  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
+  version = "5.1.5";
+  luaversion = "5.1";
 
   src = fetchurl {
     url = "https://www.lua.org/ftp/${name}.tar.gz";
diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index 5db774f69338..0c81af12aa5f 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   version = "${luaversion}.4";
 
   # helper functions for dealing with LUA_PATH and LUA_CPATH
-  LuaPathSearchPaths    = getLuaPath majorVersion;
-  LuaCPathSearchPaths   = getLuaCPath majorVersion;
+  LuaPathSearchPaths    = getLuaPath luaversion;
+  LuaCPathSearchPaths   = getLuaCPath luaversion;
 
   setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
@@ -54,11 +54,11 @@ stdenv.mkDerivation rec {
   configurePhase =
     if stdenv.isDarwin
     then ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${majorVersion} CC="$CC")
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version}  CC="$CC" )
     installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.${version}.dylib" INSTALL_DATA='cp -d' )
   '' else ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB")
-    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${majorVersion} liblua.so.${version}" INSTALL_DATA='cp -d' )
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB" )
+    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}" INSTALL_DATA='cp -d' )
   '';
 
   postInstall = ''
diff --git a/pkgs/development/interpreters/lua-5/5.3.nix b/pkgs/development/interpreters/lua-5/5.3.nix
index 2c5e998fbed5..8a249e298578 100644
--- a/pkgs/development/interpreters/lua-5/5.3.nix
+++ b/pkgs/development/interpreters/lua-5/5.3.nix
@@ -9,14 +9,8 @@
 
 stdenv.mkDerivation rec {
   name = "lua-${version}";
-  majorVersion = "5.3";
-  version = "${majorVersion}.4";
-
-  # helper functions for dealing with LUA_PATH and LUA_CPATH
-  LuaPathSearchPaths    = getLuaPath majorVersion;
-  LuaCPathSearchPaths   = getLuaCPath majorVersion;
-  setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
-
+  luaversion = "5.3";
+  version = "${luaversion}.5";
 
   src = fetchurl {
     url = "https://www.lua.org/ftp/${name}.tar.gz";
@@ -30,11 +24,11 @@ stdenv.mkDerivation rec {
   configurePhase =
     if stdenv.isDarwin
     then ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${version} CC="$CC")
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=macosx CFLAGS="-DLUA_USE_LINUX -fno-common -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version}  CC="$CC" )
     installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.${version}.dylib" INSTALL_DATA='cp -d' )
   '' else ''
-    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${majorVersion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB")
-    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${majorVersion} liblua.so.${version}" INSTALL_DATA='cp -d' )
+    makeFlagsArray=( INSTALL_TOP=$out INSTALL_MAN=$out/share/man/man1 PLAT=linux CFLAGS="-DLUA_USE_LINUX -O2 -fPIC${if compat then " -DLUA_COMPAT_ALL" else ""}" LDFLAGS="-fPIC" V=${luaversion} R=${version} CC="$CC" AR="$AR q" RANLIB="$RANLIB" )
+    installFlagsArray=( TO_BIN="lua luac" TO_LIB="liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}" INSTALL_DATA='cp -d' )
     cat ${./lua-5.3-dso.make} >> src/Makefile
     sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
   '';
@@ -46,7 +40,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p "$out/share/doc/lua" "$out/lib/pkgconfig"
     mv "doc/"*.{gif,png,css,html} "$out/share/doc/lua/"
-    rmdir $out/{share,lib}/lua/${majorVersion} $out/{share,lib}/lua
+    rmdir $out/{share,lib}/lua/${luaversion} $out/{share,lib}/lua
     mkdir -p "$out/lib/pkgconfig"
     cat >"$out/lib/pkgconfig/lua.pc" <<EOF
     prefix=$out
diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index 823e7c9ceb4d..5669eae96c5e 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -3,13 +3,13 @@
 { buildInputs ? [], disabled ? false, ... } @ attrs:
 
 if disabled then
-  throw "${attrs.name} not supported by interpreter lua-${lua.majorVersion}"
+  throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
 else
   lua.stdenv.mkDerivation (
     {
       makeFlags = [
         "PREFIX=$(out)"
-        "LUA_LIBDIR=$(out)/lib/lua/${lua.majorVersion}"
+        "LUA_LIBDIR=$(out)/lib/lua/${lua.luaversion}"
         "LUA_INC=-I${lua}/include"
       ];
     }
@@ -17,7 +17,7 @@ else
     attrs
     //
     {
-      name = "lua${lua.majorVersion}-" + attrs.name;
+      name = "lua${lua.luaversion}-" + attrs.name;
       buildInputs = buildInputs ++ [ lua ];
 
       setupHook = writeText "setup-hook.sh" ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ef020eca60c..2aa865b34718 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7823,6 +7823,7 @@ in
   wabt = callPackage ../development/tools/wabt { };
 
   ### LUA MODULES
+  lua-setup-hook = callPackage ../development/interpreters/lua-5/setup-hook.nix { };
 
   # don't add ./?.lua or if you do it change the checks
   # else every folder is going to be added and generate
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 1e2b2f7e7790..2ec453fd7306 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -1141,4 +1141,5 @@ with self; {
     };
   };
 
-}; in self
+});
+in packages
