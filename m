From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] working on rockspecs
Date: Mon, 15 Jan 2018 15:53:08 +0000
Message-ID: <33903.patch.3c4b3d21bdc4@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/3c4b3d21bdc49c6f30add6946c5e5fc72a2ff5fa
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/5.1.nix       |  1 -
 pkgs/development/interpreters/lua-5/5.2.nix       | 11 +++++------
 .../interpreters/lua-5/build-lua-package.nix      | 15 +++++++++++++--
 .../lua-modules/generated-packages.nix            |  6 ++++--
 pkgs/development/lua-modules/overrides.nix        |  2 ++
 pkgs/development/tools/misc/luarocks/default.nix  | 11 ++++++++---
 .../development/tools/misc/luarocks/setup-hook.sh | 10 ++++++++++
 7 files changed, 42 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
index 85b6956dfa30..d6d0da866e87 100644
--- a/pkgs/development/interpreters/lua-5/5.1.nix
+++ b/pkgs/development/interpreters/lua-5/5.1.nix
@@ -14,7 +14,6 @@ let
     name = "lua-arch.patch";
   };
    luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
-  # luaPackages = (callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;}) self ;
 in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index 0c81af12aa5f..02eee5235c3f 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -5,7 +5,7 @@
 , makeWrapper
 , lua-setup-hook, callPackage
 , self
-, getLuaPath, getLuaCPath
+# , getLuaPath, getLuaCPath
 , luaPackages, packageOverrides ? (self: super: {})
 }:
 
@@ -15,6 +15,7 @@ let
     sha256 = "1by1dy4ql61f5c6njq9ibf9kaqm3y633g2q8j54iyjr4cxvqwqz9";
     name = "lua-arch.patch";
   };
+  luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
 in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
@@ -22,8 +23,8 @@ stdenv.mkDerivation rec {
   version = "${luaversion}.4";
 
   # helper functions for dealing with LUA_PATH and LUA_CPATH
-  LuaPathSearchPaths    = getLuaPath luaversion;
-  LuaCPathSearchPaths   = getLuaCPath luaversion;
+  LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
+  LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
 
   setupHook = lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
@@ -37,9 +38,7 @@ stdenv.mkDerivation rec {
   patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else [ dsoPatch ];
 
 
-  passthru = let
-    luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
-  in rec {
+  passthru = rec {
     # executable = "${libPrefix}m";
     buildEnv = callPackage ./wrapper.nix { lua = self;
     inherit (luaPackages) requiredLuaModules;
diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index efbb449120ed..0d9a730c3f48 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -17,6 +17,9 @@ name ? "${attrs.pname}-${attrs.version}"
 # by default prefix `name` e.g. "lua5.2-${name}"
 , namePrefix ? "lua" + lua.luaversion + "-"
 
+# for rockspec derivations, we need to
+, srcs ? null
+
 # Dependencies for building the package
 , buildInputs ? []
 
@@ -53,9 +56,11 @@ name ? "${attrs.pname}-${attrs.version}"
 # as explained in https://github.com/luarocks/luarocks/issues/766
 , extraConfig ? ""
 
-# relative to srcRoot, path to the rockspec to use
+# relative to srcRoot, path to the rockspec to use when using j
 , rockspecFilename ?  "../*.rockspec"
 
+, rockspecBased ? srcs != null
+
 , ... } @ attrs:
 
 
@@ -85,6 +90,10 @@ let
     ${extraConfig}
   '';
 
+  #
+  rockspecs = lib.filter (a: lib.hasSuffix ".rockspec" ) srcs;
+  rockspecFilename = if rockspecs == [] then null else builtins.head rockspecs;
+
 in
 toLuaModule ( lua.stdenv.mkDerivation (
 builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
@@ -157,7 +166,9 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
     # we force the use of the upper level since it is
     # the sole rockspec in that folder
     # maybe we could reestablish dependency checking via passing --rock-trees
-    $LUAROCKS make --deps-mode=none --tree $out ${rockspecFilename}
+    echo "ROCKSPEC $rockspecFilename"
+    nix_warn "cwd: $PWD"
+    $LUAROCKS make --deps-mode=none --tree $out ''${rockspecFilename}
 
     # to prevent collisions when creating environments
     # also added -f as it doesn't always exist
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index beb04d3dd00f..27fb35987aef 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -838,10 +838,12 @@ luv = buildLuarocksPackage {
       (fetchurl {
     url    = https://luarocks.org/luv-1.22.0-1.rockspec;
     sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
-  }) (fetchurl {
+  })
+  (fetchurl {
     url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
     sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
-  })  ];
+  })
+  ];
   disabled = ( luaOlder "5.1");
 
   propagatedBuildInputs = [lua pkgs.libuv ];
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index a2fb465f3cf2..bdce34545dbe 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -96,6 +96,8 @@ with self; with pkgs;
 
   luv = super.luv.overrideAttrs(oa: {
     propagatedBuildInputs = oa.propagatedBuildInputs ++ [pkgs.libuv ];
+    # deps/lua-compat-5.3/rockspecs/compat53-0.5-1.rockspec
+    rockspecFilename = "deps/lua-compat-5.3/rockspecs/compat53-scm-0.rockspec";
   });
 
   busted = super.busted.overrideAttrs(oa: {
diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index 02ba1a69d535..e1d2928bff95 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -1,6 +1,6 @@
 {stdenv, fetchurl
 , curl, makeWrapper, which, unzip
-,lua
+, lua
 # for 'luarocks pack'
 , zip
 # some packages need to be compiled with cmake
@@ -57,12 +57,17 @@ toLuaModule (stdenv.mkDerivation {
 
   propagatedBuildInputs = [ zip unzip cmake ];
 
-  # unpack hook for src.rock files
+  # unpack hook for src.rock and rockspec files
   setupHook = ./setup-hook.sh;
 
-  # cmake is just to compile packages wit cmake types, not luarocks itself
+  # cmake is just to compile packages with "cmake" buildType, not luarocks itself
   dontUseCmakeConfigure = true;
 
+  shellHook = ''
+    export PATH="src/bin:''${PATH:-}"
+    export LUA_PATH="src/?.lua;''${LUA_PATH:-}"
+  '';
+
   meta = with stdenv.lib; {
     inherit (s) version;
     description = ''A package manager for Lua'';
diff --git a/pkgs/development/tools/misc/luarocks/setup-hook.sh b/pkgs/development/tools/misc/luarocks/setup-hook.sh
index 14391e4f3744..4207c855c6fa 100644
--- a/pkgs/development/tools/misc/luarocks/setup-hook.sh
+++ b/pkgs/development/tools/misc/luarocks/setup-hook.sh
@@ -1,4 +1,14 @@
 unpackCmdHooks+=(_trySourceRock)
+unpackCmdHooks+=(_tryRockSpec)
+
+_tryRockSpec() {
+    if ! [[ "$curSrc" =~ \.rockspec$ ]]; then return 1; fi
+    # prevent failure in cmdUnpack
+    # the export is a hackish way to do it
+    export ROCKSPEC_FILENAME="$curSrc"
+    echo "Exporting ROCKSPEC_FILENAME to ''${ROCKSPEC_FILENAME}"
+}
+
 _trySourceRock() {
 
     if ! [[ "$curSrc" =~ \.src.rock$ ]]; then return 1; fi
