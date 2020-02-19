From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] luaPackages.luv: Remove install names darwin hook
Date: Wed, 19 Feb 2020 12:01:50 +0000
Message-ID: <80528.patch.3025302e5bc1@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/3025302e5bc130075d3f61527bad4f0013d38345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 6750ad15bcc0..518b9148a10b 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -302,12 +302,7 @@ with super;
     nativeBuildInputs = [
       pkgs.cmake
       super.lua.pkgs.compat53
-    ]
-    # TODO: Check if that's needed on darwin
-    ++ pkgs.lib.optionals pkgs.stdenv.isDarwin [
-      pkgs.fixDarwinDylibNames
-    ]
-    ;
+    ];
     # Fixup linking libluv.dylib, for some reason it's not linked against lua correctly.
     NIX_LDFLAGS = pkgs.lib.optionalString pkgs.stdenv.isDarwin
       (if isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
