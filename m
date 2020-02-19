From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] luaPackages.luv: Use lua-packages.nix instead of lua overrides.nix
Date: Wed, 19 Feb 2020 12:01:52 +0000
Message-ID: <80528.patch.f1f3d05953ca@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/f1f3d05953ca3f44dfd7011309cd239d5833413c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove luv from lua-packages.csv
---
 maintainers/scripts/luarocks-packages.csv     |  1 -
 .../lua-modules/generated-packages.nix        | 19 --------
 pkgs/development/lua-modules/overrides.nix    | 40 -----------------
 pkgs/top-level/lua-packages.nix               | 45 +++++++++++++++++++
 4 files changed, 45 insertions(+), 60 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index cb934ae37525..a4657c76014b 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -64,7 +64,6 @@ luautf8,,,,,pstn
 luazip,,,,,
 lua-yajl,,,,,pstn
 luuid,,,,,
-luv,,,,,
 markdown,,,,,
 mediator_lua,,,,,
 mpack,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 2a4146577ff0..6f4d7745cf4a 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1324,25 +1324,6 @@ luuid = buildLuarocksPackage {
     };
   };
 };
-luv = buildLuarocksPackage {
-  pname = "luv";
-  version = "1.34.1-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luv-1.34.1-1.src.rock;
-    sha256 = "044cyp25xn35nj5qp1hx04lfkzrpa6adhqjshq2g7wvbga77p1q0";
-  };
-  disabled = (luaOlder "5.1");
-  propagatedBuildInputs = [ lua ];
-
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/luvit/luv";
-    description = "Bare libuv bindings for lua";
-    license = {
-      fullName = "Apache 2.0";
-    };
-  };
-};
 markdown = buildLuarocksPackage {
   pname = "markdown";
   version = "0.33-1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 518b9148a10b..d2db005100f8 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -271,46 +271,6 @@ with super;
     '';
   });
 
-  luv = pkgs.stdenv.mkDerivation rec {
-
-    pname = super.luv.pname;
-    version = super.luv.version;
-
-    src = pkgs.fetchFromGitHub {
-      owner = "luvit";
-      repo = pname;
-      rev = version;
-      sha256 = "0lg3kncaka1mx18k0w4wsylsa6xnp7m11n68wgn38sph7f2nn1x9";
-    };
-
-    # So we can be sure no internal dependency is used from the repo and that
-    # everything is provided by us
-    postUnpack = ''
-     rm -rf deps
-    '';
-
-    cmakeFlags = [
-      "-DWITH_SHARED_LIBUV=ON"
-      "-DLUA_BUILD_TYPE=System"
-      "-DBUILD_MODULE=OFF"
-      "-DBUILD_SHARED_LIBS=ON"
-      "-DLUA_COMPAT53_DIR=${super.lua.pkgs.compat53}"
-    ];
-
-    buildInputs = [ pkgs.libuv ];
-
-    nativeBuildInputs = [
-      pkgs.cmake
-      super.lua.pkgs.compat53
-    ];
-    # Fixup linking libluv.dylib, for some reason it's not linked against lua correctly.
-    NIX_LDFLAGS = pkgs.lib.optionalString pkgs.stdenv.isDarwin
-      (if isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
-    propagatedBuildInputs = [ lua ];
-
-    meta = super.luv.meta;
-  };
-
   rapidjson = super.rapidjson.override({
     preBuild = ''
       sed -i '/set(CMAKE_CXX_FLAGS/d' CMakeLists.txt
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 7f29d47a993c..1a5c4e1fc965 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -99,6 +99,51 @@ with self; {
 
   luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
 
+  luv = pkgs.stdenv.mkDerivation rec {
+    pname = "luv";
+    version = "1.34.1-1";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "luvit";
+      repo = pname;
+      rev = version;
+      sha256 = "0lg3kncaka1mx18k0w4wsylsa6xnp7m11n68wgn38sph7f2nn1x9";
+    };
+    disabled = (luaOlder "5.1");
+
+    # So we can be sure no internal dependency is used from the repo and that
+    # everything is provided by us
+    postUnpack = ''
+     rm -rf deps
+    '';
+
+    cmakeFlags = [
+      "-DWITH_SHARED_LIBUV=ON"
+      "-DLUA_BUILD_TYPE=System"
+      "-DBUILD_MODULE=OFF"
+      "-DBUILD_SHARED_LIBS=ON"
+      "-DLUA_COMPAT53_DIR=${lua.pkgs.compat53}"
+    ];
+
+    buildInputs = [ pkgs.libuv ];
+
+    nativeBuildInputs = [
+      pkgs.cmake
+      lua.pkgs.compat53
+    ];
+    # Fixup linking libluv.dylib, for some reason it's not linked against lua correctly.
+    NIX_LDFLAGS = pkgs.lib.optionalString pkgs.stdenv.isDarwin
+      (if isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
+    propagatedBuildInputs = [ lua ];
+
+    meta = with stdenv.lib; {
+      homepage = "https://github.com/luvit/luv";
+      description = "Bare libuv bindings for lua";
+      license = {
+        fullName = "Apache 2.0";
+      };
+    };
+  };
   luxio = buildLuaPackage rec {
     name = "luxio-${version}";
     version = "13";
