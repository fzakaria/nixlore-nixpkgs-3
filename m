From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] luaPackages.libluv: init at 1.34.2-0
Date: Wed, 19 Feb 2020 12:01:55 +0000
Message-ID: <80528.patch.29018e4b90b4@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/29018e4b90b4eccf188bab70bce329a3bac07ffe
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it a stdenv.mkDerivation version of luaPackages.luv.
---
 pkgs/top-level/lua-packages.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index fb895617cd85..8bdba4c9c854 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -99,7 +99,19 @@ with self; {
 
   luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
 
-  luv = pkgs.stdenv.mkDerivation rec {
+  # This package is very much like `lua.pkgs.luv`, but it's not defined as a
+  # module because it fails to install some files if we use
+  # `buildLuarocksPackage` instead of `mkDerivation`. However, if another
+  # package (e.g lua.pkgs.nvim-client) would require `luv =
+  # stdenv.mkDerivation`, it would not detect it and hence it would fail to
+  # build.
+
+  # The workaround implemented here is to create 2 versions of `libluv` while
+  # `luv` is still defined by lua's generated packages and still overriden as
+  # necessary in lua's overrides. This version is used in neovim and every
+  # other package that needs luv as a shared library (not as a mere lua
+  # module).
+  libluv = pkgs.stdenv.mkDerivation rec {
     pname = "luv";
     version = "1.34.2-0";
 
