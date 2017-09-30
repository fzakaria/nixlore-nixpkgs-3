From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] luajitPackages.mpack: disable with new isLuaJIT function insead of marking it as broken
Date: Sat, 30 Sep 2017 14:19:13 +0000
Message-ID: <29954.patch.b83c89b6b488@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954/commits/b83c89b6b488653d935e038a4d1763e0f814caa5
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index ff1108471bdb..bea78a4c7dfe 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -14,6 +14,7 @@
 let
   isLua51 = lua.luaversion == "5.1";
   isLua52 = lua.luaversion == "5.2";
+  isLuaJIT = (builtins.parseDrvName lua.name).name == "luajit";
 
   platformString =
     if stdenv.isDarwin then "macosx"
@@ -534,13 +535,13 @@ let
       "LUA_VERSION_MAJ_MIN="
       "LUA_CMOD_INSTALLDIR=$$out/lib/lua/${lua.luaversion}"
     ];
+    # gcc -llua fails with luajit.
+    disabled = isLuaJIT;
     meta = {
       description = "Simple implementation of msgpack in C Lua 5.1";
       homepage = "https://github.com/tarruda/libmpack";
       platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
       license = stdenv.lib.licenses.mit;
-      # gcc -llua fails with luajit
-      broken = (builtins.parseDrvName lua.name).name != "lua";
     };
   };
 
