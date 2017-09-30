From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] luajitPackages: disable luaexpat, luazip and cjson as their builds fail
Date: Sat, 30 Sep 2017 14:19:14 +0000
Message-ID: <29954.patch.152d294479a5@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954/commits/152d294479a5fa7ddfb6c59d58719777ea2cb11c
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index bea78a4c7dfe..164b8258162d 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -151,6 +151,8 @@ let
         EXPAT_INC="-I${expat.dev}/include");
     '';
 
+    disabled = isLuaJIT;
+
     meta = {
       homepage = "http://matthewwild.co.uk/projects/luaexpat";
       platforms = stdenv.lib.platforms.unix;
@@ -333,7 +335,7 @@ let
     buildInputs = [ unzip zziplib ];
     patches = [ ../development/lua-modules/zip.patch ];
     # does not currently work under lua 5.2
-    disabled = isLua52;
+    disabled = isLua52 || isLuaJIT;
     meta = {
       homepage = "https://github.com/luaforge/luazip";
       platforms = stdenv.lib.platforms.linux;
@@ -484,6 +486,7 @@ let
       rm -rf $out/share/lua/${lua.luaversion}/cjson/tests
     '';
     installTargets = "install install-extra";
+    disabled = isLuaJIT;
     meta = {
       description = "Lua C extension module for JSON support";
       license = stdenv.lib.licenses.mit;
