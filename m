From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Assertion throws err message on fail in buildLuaPackage
Date: Fri, 19 Sep 2014 20:14:07 +0000
Message-ID: <4173.patch.7b03d0912184@nixpkgs.nixlore.dev>
In-Reply-To: <4173@nixpkgs.nixlore.dev>
References: <4173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4173/commits/7b03d09121840ee1a31b19210a1493b18c06f490
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lua-modules/generic/default.nix           | 37 ++++++++++---------
 pkgs/top-level/lua-packages.nix               |  1 -
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index f5ea77c2f143..2a44cdfca0b0 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -2,22 +2,23 @@ lua:
 
 { buildInputs ? [], disabled ? false, ... } @ attrs:
 
-assert !disabled;
+if disabled then
+  throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
+else
+  lua.stdenv.mkDerivation ({
 
-lua.stdenv.mkDerivation ({
-
-    preBuild = ''
-      makeFlagsArray=(
-        PREFIX=$out
-        LUA_LIBDIR="$out/lib/lua/${lua.luaversion}"
-        LUA_INC="-I${lua}/include");
-    '';
-  }
-  //
-  attrs
-  //
-  {
-    name = "lua${lua.luaversion}-" + attrs.name;
-    buildInputs = buildInputs ++ [ lua ];
-  }
-)
+      preBuild = ''
+        makeFlagsArray=(
+          PREFIX=$out
+          LUA_LIBDIR="$out/lib/lua/${lua.luaversion}"
+          LUA_INC="-I${lua}/include");
+      '';
+    }
+    //
+    attrs
+    //
+    {
+      name = "lua${lua.luaversion}-" + attrs.name;
+      buildInputs = buildInputs ++ [ lua ];
+    }
+  )
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 88216413576a..2e52056df330 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -8,7 +8,6 @@
 {fetchurl, stdenv, lua}:
 
 let self = _self; _self = with self; {
-
   inherit (stdenv.lib) maintainers;
 
   #define build lua package function
