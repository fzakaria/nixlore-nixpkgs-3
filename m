From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] luakit: attempt at fixing
Date: Thu, 14 Feb 2019 04:42:47 +0000
Message-ID: <55747.patch.110b4ccc122b@nixpkgs.nixlore.dev>
In-Reply-To: <55747@nixpkgs.nixlore.dev>
References: <55747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55747/commits/110b4ccc122bb7c7dde74467ae010275955792a8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/luakit/default.nix | 8 ++++++++
 pkgs/development/interpreters/luajit/default.nix         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index c8d7f30f182e..0aa2a7046ef6 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -52,6 +52,14 @@ in stdenv.mkDerivation rec {
       --set LUA_PATH '${luaKitPath};${luaPath};'
       --set LUA_CPATH '${luaCPath};'
     )
+    make DEVELOPMENT_PATHS=0 INSTALLDIR=$out PREFIX=$out XDGPREFIX=$out/etc/xdg USE_GTK3=1 install
+    wrapProgram $out/bin/luakit                                         \
+      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"                         \
+      --prefix LUA_PATH ';' '${luaKitPath}'
+    make DEVELOPMENT_PATHS=0 INSTALLDIR=$out PREFIX=$out XDGPREFIX=$out/etc/xdg USE_GTK3=1 install
+    wrapProgram $out/bin/luakit                                         \
+      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"                         \
+      --prefix LUA_PATH ';' "${luaKitPath};${luaEnv.luaPath}"
   '';
     # make DEVELOPMENT_PATHS=0 INSTALLDIR=$out PREFIX=$out XDGPREFIX=$out/etc/xdg USE_GTK3=1 install
     # wrapProgram $out/bin/luakit                                         \
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index abd1fda47cb6..b25b47d9c53f 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation rec {
     withPackages = import ../lua-5/with-packages.nix { inherit buildEnv luaPackages;};
     pkgs = luaPackages;
     interpreter = "${self}/bin/lua";
+    luaPath = lib.concatMapStringsSep ";" (x: "${buildEnv}/" + x) LuaPathSearchPaths;
+    luaCPath = lib.concatMapStringsSep ";" (x: "${buildEnv}/" + x) LuaCPathSearchPaths;
   };
 
   meta = with stdenv.lib; extraMeta // {
