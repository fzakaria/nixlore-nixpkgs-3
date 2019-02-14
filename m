From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] luakit: use lua environments
Date: Thu, 14 Feb 2019 04:42:46 +0000
Message-ID: <55747.patch.5f1e5782a137@nixpkgs.nixlore.dev>
In-Reply-To: <55747@nixpkgs.nixlore.dev>
References: <55747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55747/commits/5f1e5782a1377658eed2983b7697e32c98408952
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package was passing the package version of a specific lua interpreter
which made nix review fails.
(Also in the end it was just using luajit).
---
 .../networking/browsers/luakit/default.nix        | 15 +++++++--------
 pkgs/top-level/all-packages.nix                   |  5 +----
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index 60e9c603e29e..c8d7f30f182e 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -1,15 +1,10 @@
 { stdenv, fetchFromGitHub, pkgconfig, wrapGAppsHook
-, help2man, lua5, luafilesystem, luajit, sqlite
+, help2man, luajit, sqlite
 , webkitgtk, gtk3, gst_all_1, glib-networking
 }:
 
 let
-  lualibs = [luafilesystem];
-  getPath       = lib : type : "${lib}/lib/lua/${lua5.luaversion}/?.${type};${lib}/share/lua/${lua5.luaversion}/?.${type}";
-  getLuaPath    = lib : getPath lib "lua";
-  getLuaCPath   = lib : getPath lib "so";
-  luaPath       = stdenv.lib.concatStringsSep ";" (map getLuaPath lualibs);
-  luaCPath      = stdenv.lib.concatStringsSep ";" (map getLuaCPath lualibs);
+  luaEnv = luajit.withPackages(ps: [ps.luafilesystem]);
 
 in stdenv.mkDerivation rec {
   pname = "luakit";
@@ -27,7 +22,7 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    webkitgtk lua5 luafilesystem luajit sqlite gtk3
+    webkitgtk luaEnv sqlite gtk3
     gst_all_1.gstreamer gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly
     gst_all_1.gst-libav
@@ -58,6 +53,10 @@ in stdenv.mkDerivation rec {
       --set LUA_CPATH '${luaCPath};'
     )
   '';
+    # make DEVELOPMENT_PATHS=0 INSTALLDIR=$out PREFIX=$out XDGPREFIX=$out/etc/xdg USE_GTK3=1 install
+    # wrapProgram $out/bin/luakit                                         \
+    #   --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"                         \
+    #   --prefix LUA_PATH ';' '${luaKitPath}'
 
   meta = with stdenv.lib; {
     description = "Fast, small, webkit based browser framework extensible in Lua";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb1fa5e5ebc3..01039fe6a3c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18571,10 +18571,7 @@ in
     flavour = "git";
   };
 
-  luakit = callPackage ../applications/networking/browsers/luakit {
-    inherit (lua51Packages) luafilesystem;
-    lua5 = lua5_1;
-  };
+  luakit = callPackage ../applications/networking/browsers/luakit { };
 
   looking-glass-client = callPackage ../applications/virtualization/looking-glass-client { };
 
