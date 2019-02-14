From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] WIP
Date: Thu, 14 Feb 2019 04:42:48 +0000
Message-ID: <55747.patch.b8bf7f68aaee@nixpkgs.nixlore.dev>
In-Reply-To: <55747@nixpkgs.nixlore.dev>
References: <55747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55747/commits/b8bf7f68aaeebd671f1743ca82231bbdef2c6bb3
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/luakit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index 0aa2a7046ef6..4f0bf84f1343 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -59,7 +59,8 @@ in stdenv.mkDerivation rec {
     make DEVELOPMENT_PATHS=0 INSTALLDIR=$out PREFIX=$out XDGPREFIX=$out/etc/xdg USE_GTK3=1 install
     wrapProgram $out/bin/luakit                                         \
       --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"                         \
-      --prefix LUA_PATH ';' "${luaKitPath};${luaEnv.luaPath}"
+      --prefix LUA_PATH ';' "${luaKitPath};${luaEnv.luaPath}"           \
+      --prefix LUA_CPATH ';' "${luaKitPath};${luaEnv.luaCPath}"
   '';
     # make DEVELOPMENT_PATHS=0 INSTALLDIR=$out PREFIX=$out XDGPREFIX=$out/etc/xdg USE_GTK3=1 install
     # wrapProgram $out/bin/luakit                                         \
