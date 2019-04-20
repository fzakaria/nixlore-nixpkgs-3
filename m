From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cleanup
Date: Sat, 20 Apr 2019 08:11:02 +0000
Message-ID: <59919.patch.3b1d9ba32329@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919/commits/3b1d9ba323290d5f93df0f721ece3a43086567a4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/default.nix            | 40 ++++++-------------
 .../interpreters/lua-5/interpreter.nix        |  5 +--
 2 files changed, 15 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index cdbec337fede..bc6c43a402c8 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -16,11 +16,7 @@ let
 in rec {
 
   lua5_3 = (callPackage ./interpreter.nix {
-    sourceVersion = {
-      major = "5";
-      minor = "3";
-      patch = "5";
-    };
+    sourceVersion = { major = "5"; minor = "3"; patch = "5"; };
     hash = "0c2eed3f960446e1a3e4b9a1ca2f3ff893b6ce41942cf54d5dd59ab4b3b058ac";
     patches = lib.optionals stdenv.isDarwin [ ./5.2.darwin.patch ] ;
   }).overrideAttrs( oa: {
@@ -29,44 +25,34 @@ in rec {
       sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
     '';
 
-    # a grep a
     postBuild = stdenv.lib.optionalString (!stdenv.isDarwin) ''
-      set -x
       ( cd src; make $makeFlags "''${makeFlagsArray[@]}" liblua.so )
-      set +x
     '';
   });
 
+  lua5_3_compat = lua5_3.override({
+    compat = true;
+  });
+
+
   lua5_2 = callPackage ./interpreter.nix {
-    sourceVersion = {
-      major = "5";
-      minor = "2";
-      patch = "4";
-    };
+    sourceVersion = { major = "5"; minor = "2"; patch = "4"; };
     hash = "0jwznq0l8qg9wh5grwg07b5cy3lzngvl5m2nl1ikp6vqssmf9qmr";
     patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else [ dsoPatch52 ];
   };
 
+  lua5_2_compat = lua5_2.override({
+    compat = true;
+  });
+
+
   lua5_1 = callPackage ./interpreter.nix {
-    sourceVersion = {
-      major = "5";
-      minor = "1";
-      patch = "5";
-    };
+    sourceVersion = { major = "5"; minor = "1"; patch = "5"; };
     hash = "2640fc56a795f29d28ef15e13c34a47e223960b0240e8cb0a82d9b0738695333";
-
     patches = (if stdenv.isDarwin then [ ./5.1.darwin.patch ] else [ dsoPatch51 ])
       ++ [ ./5.1.0004-Fix-stack-overflow-in-vararg-functions.patch ];
   };
 
-  lua5_2_compat = lua5_2.override({
-    compat = true;
-  });
-
-  lua5_3_compat = lua5_3.override({
-    compat = true;
-  });
-
   luajit_2_0 = import ../luajit/2.0.nix {
     self = luajit_2_0;
     inherit callPackage lib;
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index b91630f1e2c5..d6bf3d95d724 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -1,10 +1,8 @@
 { stdenv, fetchurl, readline
 , compat ? false
 , callPackage
-# TODO remove ?
 , packageOverrides ? (self: super: {})
 , sourceVersion
-# for now sha256, then use SRI https://github.com/NixOS/nixpkgs/pull/59215#discussion_r274783187
 , hash
 , patches ? []
 }:
@@ -29,11 +27,12 @@ self = stdenv.mkDerivation rec {
 
   inherit patches;
 
+  # see configurePhase for additionnal flags that contain space
   makeFlags = [
     "INSTALL_TOP=${placeholder "out"}"
     "INSTALL_MAN=${placeholder "out"}/share/man/man1"
     "R=${version}"
-    ''LDFLAGS="-fPIC"''
+    "LDFLAGS=-fPIC"
     "V=${luaversion}"
   ] ++ (if stdenv.isDarwin then [
     "PLAT=macosx"
