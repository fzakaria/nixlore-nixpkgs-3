From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luakit: New expression
Date: Sat, 08 Feb 2014 13:49:08 +0000
Message-ID: <1708.patch.7b7732cde7a2@nixpkgs.nixlore.dev>
In-Reply-To: <1708@nixpkgs.nixlore.dev>
References: <1708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1708/commits/7b7732cde7a2deb6743c385e15f6b484e765626b
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../networking/browsers/luakit/default.nix    | 41 +++++++++++++++++++
 .../interpreters/lua-5/filesystem.nix         | 21 ++++++++++
 pkgs/top-level/all-packages.nix               |  9 ++++
 4 files changed, 72 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/luakit/default.nix
 create mode 100644 pkgs/development/interpreters/lua-5/filesystem.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fa0d1d81e611..68cbb46c7ee4 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -14,6 +14,7 @@
   astsmtl = "Alexander Tsamutali <astsmtl@yandex.ru>";
   aszlig = "aszlig <aszlig@redmoonstudios.org>";
   bbenoist = "Baptist BENOIST <return_0@live.com>";
+  bennofs = "Benno Fünfstück <benno.fuenfstueck@gmail.com>";
   bjg = "Brian Gough <bjg@gnu.org>";
   bjornfor = "Bjørn Forsman <bjorn.forsman@gmail.com>";
   bluescreen303 = "Mathijs Kwik <mathijs@bluescreen303.nl>";
diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
new file mode 100644
index 000000000000..11fb061904a2
--- /dev/null
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, lua5, webkit_gtk2, libunique, sqlite, pkgconfig, gtk, libsoup, git, lua5_filesystem, makeWrapper, glib_networking, gsettings_desktop_schemas, help2man }:
+
+stdenv.mkDerivation rec {
+  name = "luakit-${version}"; 
+  version = "2012.09.13-r1";
+  src = fetchurl {
+    url = "https://github.com/mason-larobina/luakit/tarball/${version}";
+    name = "luakit-${version}.tar.gz";
+    sha256 = "0ck1yw08nx6wklzjjlh5ljxza6zw0mjvlllbk5v2j0qzl7ym12b8";
+  };
+
+  buildInputs = [ lua5 webkit_gtk2 libunique sqlite pkgconfig gtk libsoup git makeWrapper help2man ];
+  postPatch = '' 
+    sed -i -e "s/DESTDIR/INSTALLDIR/" ./Makefile
+    sed -i -e "s|/etc/xdg/luakit/|$out/etc/xdg/luakit/|" lib/lousy/util.lua
+    patchShebangs ./build-utils
+  '';
+  buildPhase = '' 
+    make DEVELOPMENT_PATHS=0 PREFIX=$out 
+  '';
+  installPhase = '' 
+    make DEVELOPMENT_PATHS=0 PREFIX=$out install 
+    wrapProgram "$out/bin/luakit"                                                       \
+      --prefix GIO_EXTRA_MODULES : "${glib_networking}/lib/gio/modules"                 \
+      --prefix XDG_DATA_DIRS : "${gsettings_desktop_schemas}/share"                     \
+      --prefix XDG_DATA_DIRS : "$out/usr/share/"                                        \
+      --prefix XDG_DATA_DIRS : "$out/share/"                                            \
+      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"                                         \
+      --prefix LUA_PATH    ";" "$out/share/luakit/lib/?/init.lua"                       \
+      --prefix LUA_PATH    ";" "$out/share/luakit/lib/?.lua"                            \
+      --prefix LUA_CPATH   ";" "${lua5_filesystem}/lib/lua/${lua5.luaversion}/?.so"     \
+      --prefix LUA_CPATH   ";" "${lua5}/lib/lua/${lua5.luaversion}/?.so"
+  '';
+
+  meta = {
+    homepage = "http://mason-larobina.github.io/luakit/";
+    description = "Fast, small, webkit based browser framework extensible by Lua.";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.bennofs ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/interpreters/lua-5/filesystem.nix b/pkgs/development/interpreters/lua-5/filesystem.nix
new file mode 100644
index 000000000000..d36ba6baef44
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/filesystem.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchgit, lua5 }:
+
+stdenv.mkDerivation rec {
+  name = "lua-filesystem-${version}";
+  version = "95573506c5b92d2fdc32b162a3ad86d2da8d4f15";
+  src = fetchgit {
+    url = https://github.com/keplerproject/luafilesystem;
+    rev = version;
+    sha256 = "6e24d1ddd6c576485b1bcd8c0bc9708f04649ff326629f6b4063214fadda9614";
+  };
+
+  buildPhase = '' make LUA_INC="${lua5}/include" PREFIX=$out '';
+  installPhase = '' make LUA_INC="${lua5}/include" PREFIX=$out install '';
+  
+  meta = {
+    homepage = http://keplerproject.github.io/luafilesystem/;
+    description = "LuaFileSystem is a Lua library developed to complement the set of functions related to file systems offered by the standard Lua distribution.";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.bennofs ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 666d573d3964..a29e7cc79414 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3146,6 +3146,8 @@ let
 
   lua5_sockets = callPackage ../development/interpreters/lua-5/sockets.nix {};
 
+  lua5_filesystem = callPackage ../development/interpreters/lua-5/filesystem.nix {};
+
   luarocks = callPackage ../development/tools/misc/luarocks {
      lua = lua5;
   };
@@ -8310,6 +8312,13 @@ let
 
   lmms = callPackage ../applications/audio/lmms { };
 
+  luakit = callPackage ../applications/networking/browsers/luakit {};
+  luakitWrapper = wrapFirefox { 
+    browser = luakit; 
+    browserName = "luakit"; 
+    desktopName = "Luakit";
+  }; 
+
   lxdvdrip = callPackage ../applications/video/lxdvdrip { };
 
   lynx = callPackage ../applications/networking/browsers/lynx { };
