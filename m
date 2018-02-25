From: "Luka Blaskovic" <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] luaposix: remove unneeded build params
Date: Sun, 25 Feb 2018 21:40:29 +0000
Message-ID: <35581.patch.5ededa610b02@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581/commits/5ededa610b026842160d851b108315d98bcda63a
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 2ebadd5b5a18..75f2ab9e5829 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -313,11 +313,7 @@ let
     buildPhase = ''
       ${lua}/bin/lua build-aux/luke \
         package="luaposix" \
-        version="${version}" \
-        LUA="${lua}/bin/lua" \
-        LUA_INCDIR="-I${lua}/include" \
-        INST_LIBDIR="$out/lib/lua/${lua.luaversion}" \
-        INST_LUADIR="$out/share/lua/${lua.luaversion}"
+        version="${version}"
     '';
 
     installPhase = ''
