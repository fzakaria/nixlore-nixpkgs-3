From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Sat, 30 Sep 2017 14:19:12 +0000
Message-ID: <29954.patch.df5691d6770e@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954/commits/df5691d6770e2a8b2955ed0da2d48a01b00e4eaa
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that lua packages can override it without having to resort to setting
makeFlagsArray in preBuild.
---
 pkgs/development/lua-modules/generic/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/lua-modules/generic/default.nix b/pkgs/development/lua-modules/generic/default.nix
index 2a44cdfca0b0..7152d0b9e360 100644
--- a/pkgs/development/lua-modules/generic/default.nix
+++ b/pkgs/development/lua-modules/generic/default.nix
@@ -5,14 +5,13 @@ lua:
 if disabled then
   throw "${attrs.name} not supported by interpreter lua-${lua.luaversion}"
 else
-  lua.stdenv.mkDerivation ({
-
-      preBuild = ''
-        makeFlagsArray=(
-          PREFIX=$out
-          LUA_LIBDIR="$out/lib/lua/${lua.luaversion}"
-          LUA_INC="-I${lua}/include");
-      '';
+  lua.stdenv.mkDerivation (
+    {
+      makeFlags = [
+        "PREFIX=$(out)"
+        "LUA_LIBDIR=$(out)/lib/lua/${lua.luaversion}"
+        "LUA_INC=-I${lua}/include"
+      ];
     }
     //
     attrs
