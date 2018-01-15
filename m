From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] Now fully works with rockspec :D
Date: Mon, 15 Jan 2018 15:53:11 +0000
Message-ID: <33903.patch.b58a8a94e07b@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/b58a8a94e07b788325db7a0b4416d4ef1c030582
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/lua.section.md       |   6 +-
 maintainers/scripts/lua-packages.csv          |   2 +-
 maintainers/scripts/lua_packages.sh           |  44 -
 maintainers/scripts/update-luarocks-packages  |   1 +
 pkgs/development/lua-modules/default.nix      |   8 +-
 .../lua-modules/generated-packages.nix        | 806 ++++++++----------
 pkgs/top-level/all-packages.nix               |  19 +-
 7 files changed, 382 insertions(+), 504 deletions(-)
 delete mode 100644 maintainers/scripts/lua_packages.sh

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index 03ec4dd966aa..ba909c8906c6 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -236,7 +236,9 @@ Now, `ps` is set to `lua_52Packages`, matching the version of the interpreter.
 ### Lua/nixpkgs ecosystem
 
 Lua packages can be generated with the tool after being added to the whitelist in
-maintainers/scripts/update-luarocks-packages.sh
+the CSV file <path>maintainers/scripts/lua-packages.csv</path>.
+pkg_name server version
+Then run <command>maintainers/scripts/update-luarocks-packages</command>
 
 Packages inside nixpkgs are written by hand.
 
@@ -248,7 +250,7 @@ Packages inside nixpkgs are written by hand.
 * support rockspecs
 * export/use version specific variables such as LUA_PATH_5_2/LUAROCKS_CONFIG_5_2
 * let luarocks check for dependencies via exporting the different rocktrees in temporary config
-* add luarocks supported_platforms support to luarocks2nix]]
+* add luarocks supported_platforms support to luarocks2nix
 
 ### Lua Contributing guidelines
 
diff --git a/maintainers/scripts/lua-packages.csv b/maintainers/scripts/lua-packages.csv
index eb372451441b..8ea7176fc799 100644
--- a/maintainers/scripts/lua-packages.csv
+++ b/maintainers/scripts/lua-packages.csv
@@ -40,5 +40,5 @@ mpack,http://luarocks.org/manifests/teto
 nvim-client,http://luarocks.org/manifests/teto
 busted,http://luarocks.org/manifests/teto
 luassert,http://luarocks.org/manifests/teto
-coxpcall,https://luarocks.org/manifests/hisham
+coxpcall,https://luarocks.org/manifests/hisham,1.17.0-1
 lpeg,https://luarocks.org/manifests/gvvaughan
diff --git a/maintainers/scripts/lua_packages.sh b/maintainers/scripts/lua_packages.sh
deleted file mode 100644
index 9cc726f13507..000000000000
--- a/maintainers/scripts/lua_packages.sh
+++ /dev/null
@@ -1,44 +0,0 @@
-declare -A pkg_list=(
-[ansicolors]=""
-[dkjson]=""
-[lpty]=""
-[lrexlib-gnu]=""
-[lrexlib-posix]=""
-[ltermbox]=""
-[lua-cjson]=""
-[lua-cmsgpack]=""
-[lua_cliargs]=""
-[lua-iconv]=""
-[lua-term]=""
-[lua-zlib]=""
-[luacheck]=""
-[luadbi]=""
-[luaexpat]=""
-[luaffi]="http://luarocks.org/dev"
-[luaevent]=""
-[luasocket]=""
-[luasec]=""
-[luafilesystem]=""
-[luaposix]=""
-[luasec]=""
-[luazip]=""
-[luuid]=""
-[penlight]=""
-[say]=""
-[std.normalize]=""
-[std._debug]=""
-[luv]=""
-[luasystem]=""
-
-# once we can work with rockspec, we can get rid of these
-[mediator_lua]="http://luarocks.org/manifests/teto"
-[mpack]="http://luarocks.org/manifests/teto"
-[nvim-client]="http://luarocks.org/manifests/teto"
-[busted]="http://luarocks.org/manifests/teto" #rc-3won'twork
-[luassert]="http://luarocks.org/manifests/teto"
-
-# there is an error in the rockspec buildtype "bultin"
-[coxpcall]="https://luarocks.org/manifests/hisham"
-[lpeg]="https://luarocks.org/manifests/gvvaughan"
-)
-
diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index 9f34ad096493..760ebfe8a099 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -60,6 +60,7 @@ self
 , lua
 , stdenv
 , fetchurl
+, fetchgit
 , pkgs
 , ...
 } @ args:
diff --git a/pkgs/development/lua-modules/default.nix b/pkgs/development/lua-modules/default.nix
index 9ccf36579f09..77e0bff71783 100644
--- a/pkgs/development/lua-modules/default.nix
+++ b/pkgs/development/lua-modules/default.nix
@@ -32,9 +32,11 @@ let
   commonConfiguration = configurationCommon { inherit pkgs; };
   # nixConfiguration = configurationNix { inherit pkgs haskellLib; };
 
-  generatedPackages = pkgs.callPackage ./generated-packages.nix { };
-  # generatedPackages = if (builtins.pathExists ./generated-packages.nix) then
-  #       pkgs.callPackage ./generated-packages.nix { } else (self: super: {});
+  # generatedPackages = pkgs.callPackage ./generated-packages.nix { };
+  # when the generation of the file fails, just remove it
+  generatedPackages = if (builtins.pathExists ./generated-packages.nix) then
+    pkgs.callPackage ./generated-packages.nix { }
+    else lib.warn "Missing lua generated-packages" (self: super: {});
 
   extensible-self = makeExtensible
     (extends overrides
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 119a7b2b7972..34bbb9554cde 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1,31 +1,31 @@
 /* pkgs/development/lua-modules/generated-packages.nix is an auto-generated file -- DO NOT EDIT!
 Regenerate it with:
 nixpkgs$ maintainers/scripts/update-luarocks-packages pkgs/development/lua-modules/generated-packages.nix
+
+These packages are manually refined in lua-overrides.nix
 */
 {
-# , lua
-stdenv
+self
+, lua
+, stdenv
 , fetchurl
+, fetchgit
 , pkgs
-# haskell defines packages through
-# , callPackage
-# , buildLuarocksPackage # replaced with self ?
+, ...
 } @ args:
 self: super:
 with self;
 {
-ansicolors = buildLuarocksPackage rec {
+ansicolors = buildLuarocksPackage {
   pname = "ansicolors";
   version = "1.0.2-3";
 
-  src = fetchurl {
-    url    = https://luarocks.org/ansicolors-1.0.2-3.src.rock;
-    sha256 = "1mhmr090y5394x1j8p44ws17sdwixn5a0r4i052bkfgk3982cqfz";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/ansicolors-1.0.2-3.src.rock;
+      sha256 = "1mhmr090y5394x1j8p44ws17sdwixn5a0r4i052bkfgk3982cqfz";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -36,40 +36,36 @@ ansicolors = buildLuarocksPackage rec {
     };
   };
 };
-argparse = buildLuarocksPackage rec {
+argparse = buildLuarocksPackage {
   pname = "argparse";
   version = "0.6.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/argparse-0.6.0-1.src.rock;
-    sha256 = "10ic5wppyghd1lmgwgl0lb40pv8z9fi9i87080axxg8wsr19y0p4";
-  };
-    external_deps = [ ];
-
-    propagatedBuildInputs = [lua   ] ++  external_deps;
-
+  src =  fetchurl {
+      url    = https://luarocks.org/argparse-0.6.0-1.src.rock;
+      sha256 = "10ic5wppyghd1lmgwgl0lb40pv8z9fi9i87080axxg8wsr19y0p4";
+   };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
-    homepage = https://github.com/mpeterv/argparse;
+    homepage = "https://github.com/mpeterv/argparse";
     description="A feature-rich command-line argument parser";
     license = {
       fullName = "MIT";
     };
   };
 };
-basexx = buildLuarocksPackage rec {
+basexx = buildLuarocksPackage {
   pname = "basexx";
   version = "0.4.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/basexx-0.4.0-1.src.rock;
-    sha256 = "1px8yrxg1qkk3kzdqj3siry742jdv4ysp2dmicxi15mkynqpjlzz";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/basexx-0.4.0-1.src.rock;
+      sha256 = "1px8yrxg1qkk3kzdqj3siry742jdv4ysp2dmicxi15mkynqpjlzz";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -80,18 +76,16 @@ basexx = buildLuarocksPackage rec {
     };
   };
 };
-cqueues = buildLuarocksPackage rec {
+cqueues = buildLuarocksPackage {
   pname = "cqueues";
   version = "20171014.52-0";
 
-  src = fetchurl {
-    url    = https://luarocks.org/cqueues-20171014.52-0.src.rock;
-    sha256 = "0q3iy1ja20nq2sn2n6badzhjq5kni86pfc09n5g2c46q9ja3vfzx";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/cqueues-20171014.52-0.src.rock;
+      sha256 = "0q3iy1ja20nq2sn2n6badzhjq5kni86pfc09n5g2c46q9ja3vfzx";
+   };
   disabled = ( lua.luaversion != "5.2");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="make";
 
   meta = {
@@ -102,18 +96,16 @@ cqueues = buildLuarocksPackage rec {
     };
   };
 };
-dkjson = buildLuarocksPackage rec {
+dkjson = buildLuarocksPackage {
   pname = "dkjson";
   version = "2.5-2";
 
-  src = fetchurl {
-    url    = https://luarocks.org/dkjson-2.5-2.src.rock;
-    sha256 = "1qy9bzqnb9pf9d48hik4iq8h68aw3270kmax7mmpvvpw7kkyp483";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/dkjson-2.5-2.src.rock;
+      sha256 = "1qy9bzqnb9pf9d48hik4iq8h68aw3270kmax7mmpvvpw7kkyp483";
+   };
   disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -124,18 +116,16 @@ dkjson = buildLuarocksPackage rec {
     };
   };
 };
-fifo = buildLuarocksPackage rec {
+fifo = buildLuarocksPackage {
   pname = "fifo";
   version = "0.2-0";
 
-  src = fetchurl {
-    url    = https://luarocks.org/fifo-0.2-0.src.rock;
-    sha256 = "082c5g1m8brnsqj5gnjs65bm7z50l6b05cfwah14lqaqsr5a5pjk";
-  };
-
-
-  propagatedBuildInputs = [lua   ];
+  src =  fetchurl {
+      url    = https://luarocks.org/fifo-0.2-0.src.rock;
+      sha256 = "082c5g1m8brnsqj5gnjs65bm7z50l6b05cfwah14lqaqsr5a5pjk";
+   };
 
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -146,18 +136,16 @@ fifo = buildLuarocksPackage rec {
     };
   };
 };
-lgi = buildLuarocksPackage rec {
+lgi = buildLuarocksPackage {
   pname = "lgi";
   version = "0.9.2-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lgi-0.9.2-1.src.rock;
-    sha256 = "07ajc5pdavp785mdyy82n0w6d592n96g95cvq025d6i0bcm2cypa";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lgi-0.9.2-1.src.rock;
+      sha256 = "07ajc5pdavp785mdyy82n0w6d592n96g95cvq025d6i0bcm2cypa";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="make";
 
   meta = {
@@ -168,18 +156,16 @@ lgi = buildLuarocksPackage rec {
     };
   };
 };
-lpeg_patterns = buildLuarocksPackage rec {
+lpeg_patterns = buildLuarocksPackage {
   pname = "lpeg_patterns";
   version = "0.5-0";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lpeg_patterns-0.5-0.src.rock;
-    sha256 = "0mlw4nayrsdxrh98i26avz5i4170a9brciybw88kks496ra36v8f";
-  };
-
-
-  propagatedBuildInputs = [lua lpeg   ];
+  src =  fetchurl {
+      url    = https://luarocks.org/lpeg_patterns-0.5-0.src.rock;
+      sha256 = "0mlw4nayrsdxrh98i26avz5i4170a9brciybw88kks496ra36v8f";
+   };
 
+  propagatedBuildInputs = [lua lpeg  ];
   buildType="builtin";
 
   meta = {
@@ -190,18 +176,16 @@ lpeg_patterns = buildLuarocksPackage rec {
     };
   };
 };
-lpty = buildLuarocksPackage rec {
+lpty = buildLuarocksPackage {
   pname = "lpty";
   version = "1.2.2-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lpty-1.2.2-1.src.rock;
-    sha256 = "1vxvsjgjfirl6ranz6k4q4y2dnxqh72bndbk400if22x8lqbkxzm";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lpty-1.2.2-1.src.rock;
+      sha256 = "1vxvsjgjfirl6ranz6k4q4y2dnxqh72bndbk400if22x8lqbkxzm";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="make";
 
   meta = {
@@ -212,18 +196,16 @@ lpty = buildLuarocksPackage rec {
     };
   };
 };
-lrexlib-gnu = buildLuarocksPackage rec {
+lrexlib-gnu = buildLuarocksPackage {
   pname = "lrexlib-gnu";
   version = "2.9.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lrexlib-gnu-2.9.0-1.src.rock;
-    sha256 = "036rda4rji1pbnbxk1nzjy5zmigdsiacqbzrbvciwq3lrxa2j5s2";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lrexlib-gnu-2.9.0-1.src.rock;
+      sha256 = "036rda4rji1pbnbxk1nzjy5zmigdsiacqbzrbvciwq3lrxa2j5s2";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -234,18 +216,16 @@ lrexlib-gnu = buildLuarocksPackage rec {
     };
   };
 };
-lrexlib-posix = buildLuarocksPackage rec {
+lrexlib-posix = buildLuarocksPackage {
   pname = "lrexlib-posix";
   version = "2.9.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lrexlib-posix-2.9.0-1.src.rock;
-    sha256 = "0ifpybf4m94g1nk70l0f5m45gph0rbp5wrxrl1hnw8ibv3mc1b1r";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lrexlib-posix-2.9.0-1.src.rock;
+      sha256 = "0ifpybf4m94g1nk70l0f5m45gph0rbp5wrxrl1hnw8ibv3mc1b1r";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -256,18 +236,16 @@ lrexlib-posix = buildLuarocksPackage rec {
     };
   };
 };
-ltermbox = buildLuarocksPackage rec {
+ltermbox = buildLuarocksPackage {
   pname = "ltermbox";
   version = "0.2-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/ltermbox-0.2-1.src.rock;
-    sha256 = "08jqlmmskbi1ml1i34dlmg6hxcs60nlm32dahpxhcrgjnfihmyn8";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/ltermbox-0.2-1.src.rock;
+      sha256 = "08jqlmmskbi1ml1i34dlmg6hxcs60nlm32dahpxhcrgjnfihmyn8";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -278,18 +256,16 @@ ltermbox = buildLuarocksPackage rec {
     };
   };
 };
-lua-cjson = buildLuarocksPackage rec {
+lua-cjson = buildLuarocksPackage {
   pname = "lua-cjson";
   version = "2.1.0.6-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lua-cjson-2.1.0.6-1.src.rock;
-    sha256 = "0dqqkn0aygc780kiq2lbydb255r8is7raf7md0gxdjcagp8afps5";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lua-cjson-2.1.0.6-1.src.rock;
+      sha256 = "0dqqkn0aygc780kiq2lbydb255r8is7raf7md0gxdjcagp8afps5";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -300,40 +276,46 @@ lua-cjson = buildLuarocksPackage rec {
     };
   };
 };
-lua-cmsgpack = buildLuarocksPackage rec {
+lua-cmsgpack = buildLuarocksPackage {
   pname = "lua-cmsgpack";
-  version = "0.3-2";
+  version = "0.4.0-0";
+
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/lua-cmsgpack-0.4.0-0.rockspec;
+      sha256 = "10cvr6knx3qvjcw1q9v05f2qy607mai7lbq321nx682aa0n1fzin";
+   }).outPath;
+
+   src =  fetchgit ( removeAttrs (builtins.fromJSON ''{
+  "url": "git://github.com/antirez/lua-cmsgpack.git",
+  "rev": "57b1f90cf6cec46450e87289ed5a676165d31071",
+  "date": "2018-06-14T11:56:56+02:00",
+  "sha256": "0yiwl4p1zh9qid3ksc4n9fv5bwaa9vjb0vgwnkars204xmxdj8fj",
+  "fetchSubmodules": true
+}
+ '') ["date"]) ;
 
-  src = fetchurl {
-    url    = https://luarocks.org/lua-cmsgpack-0.3-2.src.rock;
-    sha256 = "062nk6y99d24qhahwp9ss4q2xhrx40djpl4vgbpmjs8wv0ds84di";
-  };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
     homepage = "http://github.com/antirez/lua-cmsgpack";
-    description="MessagePack C implementation and bindings for Lua 5.1";
+    description="MessagePack C implementation and bindings for Lua 5.1/5.2/5.3";
     license = {
       fullName = "Two-clause BSD";
     };
   };
 };
-lua_cliargs = buildLuarocksPackage rec {
+lua_cliargs = buildLuarocksPackage {
   pname = "lua_cliargs";
   version = "3.0-2";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lua_cliargs-3.0-2.src.rock;
-    sha256 = "0qqdnw00r16xbyqn4w1xwwpg9i9ppc3c1dcypazjvdxaj899hy9w";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lua_cliargs-3.0-2.src.rock;
+      sha256 = "0qqdnw00r16xbyqn4w1xwwpg9i9ppc3c1dcypazjvdxaj899hy9w";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -344,18 +326,16 @@ lua_cliargs = buildLuarocksPackage rec {
     };
   };
 };
-lua-iconv = buildLuarocksPackage rec {
+lua-iconv = buildLuarocksPackage {
   pname = "lua-iconv";
   version = "7-3";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lua-iconv-7-3.src.rock;
-    sha256 = "03xibhcqwihyjhxnzv367q4bfmzmffxl49lmjsq77g0prw8v0q83";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lua-iconv-7-3.src.rock;
+      sha256 = "03xibhcqwihyjhxnzv367q4bfmzmffxl49lmjsq77g0prw8v0q83";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -366,17 +346,21 @@ lua-iconv = buildLuarocksPackage rec {
     };
   };
 };
-lua-term = buildLuarocksPackage rec {
+lua-term = buildLuarocksPackage {
   pname = "lua-term";
-  version = "0.3-1";
+  version = "0.7-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lua-term-0.3-1.src.rock;
-    sha256 = "1bxfaskb30hpcaz8jmv5mshp56dgxlc2bm6fgf02z556cdy3kapm";
-  };
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/lua-term-0.7-1.rockspec;
+      sha256 = "0r9g5jw7pqr1dyj6w58dqlr7y7l0jp077n8nnji4phf10biyrvg2";
+   }).outPath;
+
+   src =  fetchurl {
+      url    = https://github.com/hoelzro/lua-term/archive/0.07.tar.gz;
+      sha256 = "0c3zc0cl3a5pbdn056vnlan16g0wimv0p9bq52h7w507f72x18f1";
+   };
 
 
-  propagatedBuildInputs = [  ];
 
   buildType="builtin";
 
@@ -388,18 +372,16 @@ lua-term = buildLuarocksPackage rec {
     };
   };
 };
-lua-zlib = buildLuarocksPackage rec {
+lua-zlib = buildLuarocksPackage {
   pname = "lua-zlib";
   version = "1.2-0";
 
-  src = fetchurl {
-    url    = https://luarocks.org/lua-zlib-1.2-0.src.rock;
-    sha256 = "0qa0vnx45nxdj6fqag6fr627zsnd2bmrr9bdbm8jv6lcnyi6nhs2";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/lua-zlib-1.2-0.src.rock;
+      sha256 = "0qa0vnx45nxdj6fqag6fr627zsnd2bmrr9bdbm8jv6lcnyi6nhs2";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -410,18 +392,16 @@ lua-zlib = buildLuarocksPackage rec {
     };
   };
 };
-luacheck = buildLuarocksPackage rec {
+luacheck = buildLuarocksPackage {
   pname = "luacheck";
   version = "0.23.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luacheck-0.23.0-1.src.rock;
-    sha256 = "0akj61c7k1na2mggsckvfn9a3ljfp4agnmr9gp3mac4vin99a1cl";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luacheck-0.23.0-1.src.rock;
+      sha256 = "0akj61c7k1na2mggsckvfn9a3ljfp4agnmr9gp3mac4vin99a1cl";
+   };
   disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua argparse luafilesystem   ];
-
+  propagatedBuildInputs = [lua argparse luafilesystem  ];
   buildType="builtin";
 
   meta = {
@@ -432,18 +412,26 @@ luacheck = buildLuarocksPackage rec {
     };
   };
 };
-luadbi = buildLuarocksPackage rec {
+luadbi = buildLuarocksPackage {
   pname = "luadbi";
-  version = "0.6-2";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luadbi-0.6-2.src.rock;
-    sha256 = "1hil1h5yi44avjsvmhmvmgma2yl6yvkagxxvsvgpsdmp8jvn6gvj";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+  version = "0.7-1";
 
-  propagatedBuildInputs = [lua   ];
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/luadbi-0.7-1.rockspec;
+      sha256 = "0mx4jpxs969gd4b0bwakf81lqzzwhxwlnp77ii5kn7rjlmwp0jz1";
+   }).outPath;
+
+   src =  fetchgit ( removeAttrs (builtins.fromJSON ''{
+  "url": "git://github.com/mwild1/luadbi",
+  "rev": "73a234c4689e4f87b7520276b6159cc7f6cfd6e0",
+  "date": "2019-01-14T09:39:17+00:00",
+  "sha256": "167ivwmczhp98bxzpz3wdxcfj6vi0a10gpi7rdfjs2rbfwkzqvjh",
+  "fetchSubmodules": true
+}
+ '') ["date"]) ;
 
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -454,18 +442,16 @@ luadbi = buildLuarocksPackage rec {
     };
   };
 };
-luaexpat = buildLuarocksPackage rec {
+luaexpat = buildLuarocksPackage {
   pname = "luaexpat";
-  version = "1.3.0-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luaexpat-1.3.0-1.src.rock;
-    sha256 = "15jqz5q12i9zvjyagzwz2lrpzya64mih8v1hxwr0wl2gsjh86y5a";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
+  version = "1.3.3-1";
 
+  src =  fetchurl {
+      url    = https://luarocks.org/luaexpat-1.3.3-1.src.rock;
+      sha256 = "0ahpfnby9qqgj22bajmrqvqq70nx19388lmjm9chljfzszy0hndm";
+   };
+  disabled = ( luaOlder "5.0");
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -476,18 +462,16 @@ luaexpat = buildLuarocksPackage rec {
     };
   };
 };
-luaffi = buildLuarocksPackage rec {
+luaffi = buildLuarocksPackage {
   pname = "luaffi";
   version = "scm-1";
 
-  src = fetchurl {
-    url    = http://luarocks.org/dev/luaffi-scm-1.src.rock;
-    sha256 = "0dia66w8sgzw26bwy36gzyb2hyv7kh9n95lh5dl0158rqa6fsf26";
-  };
+  src =  fetchurl {
+      url    = http://luarocks.org/dev/luaffi-scm-1.src.rock;
+      sha256 = "0dia66w8sgzw26bwy36gzyb2hyv7kh9n95lh5dl0158rqa6fsf26";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -498,18 +482,16 @@ luaffi = buildLuarocksPackage rec {
     };
   };
 };
-luaevent = buildLuarocksPackage rec {
+luaevent = buildLuarocksPackage {
   pname = "luaevent";
-  version = "0.4.4-1";
+  version = "0.4.6-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luaevent-0.4.4-1.src.rock;
-    sha256 = "0yabg93m857mrnwyzxvpzx0jmlg8zdm0q1s3nmgrya1pmvzsz67g";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luaevent-0.4.6-1.src.rock;
+      sha256 = "0chq09nawiz00lxd6pkdqcb8v426gdifjw6js3ql0lx5vqdkb6dz";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -520,19 +502,27 @@ luaevent = buildLuarocksPackage rec {
     };
   };
 };
-luabitop = buildLuarocksPackage rec {
+luabitop = buildLuarocksPackage {
   pname = "luabitop";
-  version = "1.0.1-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luabitop-1.0.1-1.src.rock;
-    sha256 = "18w7ibgrpws6k449x14rmlir9j39wizykwxd446a3cakphjcs55x";
-  };
-  disabled = ( luaOlder "5.1");
+  version = "1.0.2-3";
 
-  propagatedBuildInputs = [lua   ];
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/luabitop-1.0.2-3.rockspec;
+      sha256 = "07y2h11hbxmby7kyhy3mda64w83p4a6p7y7rzrjqgc0r56yjxhcc";
+   }).outPath;
+
+   src =  fetchgit ( removeAttrs (builtins.fromJSON ''{
+  "url": "git://github.com/LuaDist/luabitop.git",
+  "rev": "81bb23b0e737805442033535de8e6d204d0e5381",
+  "date": "2013-02-18T16:36:42+01:00",
+  "sha256": "0lsc556hlkddjbmcdbg7wc2g55bfy743p8ywdzl8x7kk847r043q",
+  "fetchSubmodules": true
+}
+ '') ["date"]) ;
 
-  buildType="module";
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.3");
+  propagatedBuildInputs = [lua  ];
+  buildType="builtin";
 
   meta = {
     homepage = "http://bitop.luajit.org/";
@@ -542,18 +532,16 @@ luabitop = buildLuarocksPackage rec {
     };
   };
 };
-luasocket = buildLuarocksPackage rec {
+luasocket = buildLuarocksPackage {
   pname = "luasocket";
   version = "3.0rc1-2";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luasocket-3.0rc1-2.src.rock;
-    sha256 = "1isin9m40ixpqng6ds47skwa4zxrc6w8blza8gmmq566w6hz50iq";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luasocket-3.0rc1-2.src.rock;
+      sha256 = "1isin9m40ixpqng6ds47skwa4zxrc6w8blza8gmmq566w6hz50iq";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -564,40 +552,16 @@ luasocket = buildLuarocksPackage rec {
     };
   };
 };
-luasec = buildLuarocksPackage rec {
-  pname = "luasec";
-  version = "0.7-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luasec-0.7-1.src.rock;
-    sha256 = "02hbrwhfdsjw0y363b1399rdxk1jfhbqf0gnrcphpw0jlwxihgiq";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua luasocket   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/brunoos/luasec/wiki";
-    description="A binding for OpenSSL library to provide TLS/SSL communication over LuaSocket.";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-luafilesystem = buildLuarocksPackage rec {
+luafilesystem = buildLuarocksPackage {
   pname = "luafilesystem";
   version = "1.7.0-2";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luafilesystem-1.7.0-2.src.rock;
-    sha256 = "0xhmd08zklsgpnpjr9rjipah35fbs8jd4v4va36xd8bpwlvx9rk5";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luafilesystem-1.7.0-2.src.rock;
+      sha256 = "0xhmd08zklsgpnpjr9rjipah35fbs8jd4v4va36xd8bpwlvx9rk5";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -608,18 +572,16 @@ luafilesystem = buildLuarocksPackage rec {
     };
   };
 };
-luaposix = buildLuarocksPackage rec {
+luaposix = buildLuarocksPackage {
   pname = "luaposix";
   version = "34.0.4-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luaposix-34.0.4-1.src.rock;
-    sha256 = "0yrm5cn2iyd0zjd4liyj27srphvy0gjrjx572swar6zqr4dwjqp2";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luaposix-34.0.4-1.src.rock;
+      sha256 = "0yrm5cn2iyd0zjd4liyj27srphvy0gjrjx572swar6zqr4dwjqp2";
+   };
   disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [bit32 lua std_normalize   ];
-
+  propagatedBuildInputs = [bit32 lua std_normalize  ];
   buildType="command";
 
   meta = {
@@ -630,18 +592,36 @@ luaposix = buildLuarocksPackage rec {
     };
   };
 };
-luazip = buildLuarocksPackage rec {
+luasec = buildLuarocksPackage {
+  pname = "luasec";
+  version = "0.7-1";
+
+  src =  fetchurl {
+      url    = https://luarocks.org/luasec-0.7-1.src.rock;
+      sha256 = "02hbrwhfdsjw0y363b1399rdxk1jfhbqf0gnrcphpw0jlwxihgiq";
+   };
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua luasocket  ];
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/brunoos/luasec/wiki";
+    description="A binding for OpenSSL library to provide TLS/SSL communication over LuaSocket.";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luazip = buildLuarocksPackage {
   pname = "luazip";
   version = "1.2.7-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luazip-1.2.7-1.src.rock;
-    sha256 = "1yprlr1ap6bhshhy88qfphmmyg9zp1py2hj2158iw6vsva0fk03l";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luazip-1.2.7-1.src.rock;
+      sha256 = "1yprlr1ap6bhshhy88qfphmmyg9zp1py2hj2158iw6vsva0fk03l";
+   };
   disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -652,18 +632,16 @@ luazip = buildLuarocksPackage rec {
     };
   };
 };
-luuid = buildLuarocksPackage rec {
+luuid = buildLuarocksPackage {
   pname = "luuid";
   version = "20120509-2";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luuid-20120509-2.src.rock;
-    sha256 = "08q54x0m51w89np3n117h2a153wsgv3qayabd8cz6i55qm544hkg";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luuid-20120509-2.src.rock;
+      sha256 = "08q54x0m51w89np3n117h2a153wsgv3qayabd8cz6i55qm544hkg";
+   };
   disabled = ( luaOlder "5.2") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -674,18 +652,16 @@ luuid = buildLuarocksPackage rec {
     };
   };
 };
-http = buildLuarocksPackage rec {
+http = buildLuarocksPackage {
   pname = "http";
   version = "0.2-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/http-0.2-1.src.rock;
-    sha256 = "0i85rw2jq6rnqh3qjzvgjcix15spif3zza9z0x7rr2jcnsz999ir";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/http-0.2-1.src.rock;
+      sha256 = "0i85rw2jq6rnqh3qjzvgjcix15spif3zza9z0x7rr2jcnsz999ir";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua compat53 bit32 cqueues luaossl basexx lpeg lpeg_patterns fifo   ];
-
+  propagatedBuildInputs = [lua compat53 bit32 cqueues luaossl basexx lpeg lpeg_patterns fifo  ];
   buildType="builtin";
 
   meta = {
@@ -696,18 +672,22 @@ http = buildLuarocksPackage rec {
     };
   };
 };
-penlight = buildLuarocksPackage rec {
+penlight = buildLuarocksPackage {
   pname = "penlight";
-  version = "1.3.1-1";
+  version = "1.5.4-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/penlight-1.3.1-1.src.rock;
-    sha256 = "10w7yf1n3nrr5ima9aggs9zd7mwiynb29df4vl2qb6ca0p2zrihk";
-  };
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/penlight-1.5.4-1.rockspec;
+      sha256 = "07mhsk9kmdxg4i2w4mrnnd2zs34bgggi9gigfplakxin96sa6c0p";
+   }).outPath;
 
+   src =  fetchurl {
+      url    = http://stevedonovan.github.io/files/penlight-1.5.4.zip;
+      sha256 = "138f921p6kdqkmf4pz115phhj0jsqf28g33avws80d2vq2ixqm8q";
+   };
 
-  propagatedBuildInputs = [luafilesystem   ];
 
+  propagatedBuildInputs = [luafilesystem  ];
   buildType="builtin";
 
   meta = {
@@ -718,18 +698,22 @@ penlight = buildLuarocksPackage rec {
     };
   };
 };
-say = buildLuarocksPackage rec {
+say = buildLuarocksPackage {
   pname = "say";
-  version = "1.2-1";
+  version = "1.3-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/say-1.2-1.src.rock;
-    sha256 = "0x367gyfzdv853ag2bbg5a2hsis4i9ryhb5brxp9gh136in5wjcw";
-  };
-  disabled = ( luaOlder "5.1");
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/say-1.3-1.rockspec;
+      sha256 = "0bknglb0qwd6r703wp3hcb6z2xxd14kq4md3sg9al3b28fzxbhdv";
+   }).outPath;
 
-  propagatedBuildInputs = [lua   ];
+   src =  fetchurl {
+      url    = https://github.com/Olivine-Labs/say/archive/v1.3-1.tar.gz;
+      sha256 = "1jh76mxq9dcmv7kps2spwcc6895jmj2sf04i4y9idaxlicvwvs13";
+   };
 
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -740,18 +724,16 @@ say = buildLuarocksPackage rec {
     };
   };
 };
-std_normalize = buildLuarocksPackage rec {
+std_normalize = buildLuarocksPackage {
   pname = "std.normalize";
   version = "2.0.2-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/std.normalize-2.0.2-1.src.rock;
-    sha256 = "0yn60zqnxflhhlv6xk6w0ifdfxk1qcg8gq1wnrrbwsxwpipsrfjh";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/std.normalize-2.0.2-1.src.rock;
+      sha256 = "0yn60zqnxflhhlv6xk6w0ifdfxk1qcg8gq1wnrrbwsxwpipsrfjh";
+   };
   disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua std__debug   ];
-
+  propagatedBuildInputs = [lua std__debug  ];
   buildType="builtin";
 
   meta = {
@@ -762,18 +744,16 @@ std_normalize = buildLuarocksPackage rec {
     };
   };
 };
-std__debug = buildLuarocksPackage rec {
+std__debug = buildLuarocksPackage {
   pname = "std._debug";
   version = "1.0.1-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/std._debug-1.0.1-1.src.rock;
-    sha256 = "1qkcc5rph3ns9mzrfsa1671pb3hzbzfnaxvyw7zdly2b7ll88svz";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/std._debug-1.0.1-1.src.rock;
+      sha256 = "1qkcc5rph3ns9mzrfsa1671pb3hzbzfnaxvyw7zdly2b7ll88svz";
+   };
   disabled = ( luaOlder "5.1") || ( luaAtLeast "5.5");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -784,86 +764,22 @@ std__debug = buildLuarocksPackage rec {
     };
   };
 };
-inspect = buildLuarocksPackage {
-  pname = "inspect";
-  version = "3.1.1-0";
-
-   src =  fetchurl {
-    url    = https://luarocks.org/inspect-3.1.1-0.src.rock;
-    sha256 = "0k4g9ahql83l4r2bykfs6sacf9l1wdpisav2i0z55fyfcdv387za";
-  };
-  disabled = ( luaOlder "5.1");
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/kikito/inspect.lua";
-    description="Lua table visualizer, ideal for debugging";
-    license = {
-      fullName = "MIT <http://opensource.org/licenses/MIT>";
-    };
-  };
-};
-
-# luv = buildLuarocksPackage rec {
-#   pname = "luv";
-#   version = "1.22.0-0";
-
-#   src = fetchurl {
-#     url    = https://luarocks.org/luv-1.22.0-0.src.rock;
-#     sha256 = "0n58658f4kmfpmwmdmd2jvh60qgxqap982cf5cpsk4x6lilwxqmr";
-#   };
-#   disabled = ( luaOlder "5.1");
-
-#   propagatedBuildInputs = [lua pkgs.libuv];
-
-#   buildType="cmake";
-
-#   meta = {
-#     homepage = "https://github.com/luvit/luv";
-#     description="Bare libuv bindings for lua";
-#     license = {
-#       fullName = "Apache 2.0";
-#     };
-#   };
-# };
-
-# this is the version generated by our newer code !
 luv = buildLuarocksPackage {
   pname = "luv";
   version = "1.22.0-1";
 
-  # setSourceRoot = "cd
-  sourceRoot = "luv-1.22.0-1";
-  setSourceRoot = "";
-
-  knownRockspec = (fetchurl {
-    url    = https://luarocks.org/luv-1.22.0-1.rockspec;
-    sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
-  }).outPath;
-
-  # srcs = [
-  #     (fetchurl {
-  #   url    = https://luarocks.org/luv-1.22.0-1.rockspec;
-  #   sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
-  # })
-  # (fetchurl {
-  #   url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
-  #   sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
-  # })
-  # ];
-  src =
-  (fetchurl {
-    url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
-    sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
-  });
-
-  disabled = ( luaOlder "5.1");
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/luv-1.22.0-1.rockspec;
+      sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
+   }).outPath;
 
-  propagatedBuildInputs = [lua pkgs.libuv ];
+   src =  fetchurl {
+      url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
+      sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
+   };
 
-  NIX_DEBUG=8;
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua  ];
   buildType="cmake";
 
   meta = {
@@ -874,21 +790,16 @@ luv = buildLuarocksPackage {
     };
   };
 };
-
-
-
-luasystem = buildLuarocksPackage rec {
+luasystem = buildLuarocksPackage {
   pname = "luasystem";
   version = "0.2.1-0";
 
-  src = fetchurl {
-    url    = https://luarocks.org/luasystem-0.2.1-0.src.rock;
-    sha256 = "091xmp8cijgj0yzfsjrn7vljwznjnjn278ay7z9pjwpwiva0diyi";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/luasystem-0.2.1-0.src.rock;
+      sha256 = "091xmp8cijgj0yzfsjrn7vljwznjnjn278ay7z9pjwpwiva0diyi";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -899,18 +810,16 @@ luasystem = buildLuarocksPackage rec {
     };
   };
 };
-mediator_lua = buildLuarocksPackage rec {
+mediator_lua = buildLuarocksPackage {
   pname = "mediator_lua";
   version = "1.1.2-0";
 
-  src = fetchurl {
-    url    = http://luarocks.org/manifests/teto/mediator_lua-1.1.2-0.src.rock;
-    sha256 = "18j49vvs94yfk4fw0xsq4v3j4difr6c99gfba0kxairmcqamd1if";
-  };
+  src =  fetchurl {
+      url    = http://luarocks.org/manifests/teto/mediator_lua-1.1.2-0.src.rock;
+      sha256 = "18j49vvs94yfk4fw0xsq4v3j4difr6c99gfba0kxairmcqamd1if";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
@@ -921,17 +830,15 @@ mediator_lua = buildLuarocksPackage rec {
     };
   };
 };
-mpack = buildLuarocksPackage rec {
+mpack = buildLuarocksPackage {
   pname = "mpack";
   version = "1.0.7-0";
 
-  src = fetchurl {
-    url    = http://luarocks.org/manifests/teto/mpack-1.0.7-0.src.rock;
-    sha256 = "0nq4ixaminkc7fwfpivysyv0al3j5dffsvgdrnwnqdg3w7jgfbw7";
-  };
-
+  src =  fetchurl {
+      url    = http://luarocks.org/manifests/teto/mpack-1.0.7-0.src.rock;
+      sha256 = "0nq4ixaminkc7fwfpivysyv0al3j5dffsvgdrnwnqdg3w7jgfbw7";
+   };
 
-  propagatedBuildInputs = [  ];
 
   buildType="builtin";
 
@@ -943,18 +850,16 @@ mpack = buildLuarocksPackage rec {
     };
   };
 };
-nvim-client = buildLuarocksPackage rec {
+nvim-client = buildLuarocksPackage {
   pname = "nvim-client";
   version = "0.1.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/nvim-client-0.1.0-1.src.rock;
-    sha256 = "1p57mrvm0ny3yi5cydr3z9qwzyg124rjp5w7vdflf2i23z39mkma";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/nvim-client-0.1.0-1.src.rock;
+      sha256 = "1p57mrvm0ny3yi5cydr3z9qwzyg124rjp5w7vdflf2i23z39mkma";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua mpack luv coxpcall   ];
-
+  propagatedBuildInputs = [lua mpack luv coxpcall  ];
   buildType="builtin";
 
   meta = {
@@ -965,18 +870,22 @@ nvim-client = buildLuarocksPackage rec {
     };
   };
 };
-busted = buildLuarocksPackage rec {
+busted = buildLuarocksPackage {
   pname = "busted";
-  version = "2.0.rc12-1";
+  version = "2.0.rc13-0";
 
-  src = fetchurl {
-    url    = http://luarocks.org/manifests/teto/busted-2.0.rc12-1.src.rock;
-    sha256 = "18fzdc7ww4nxwinnw9ah5hi329ghrf0h8xrwcy26lk9qcs9n079z";
-  };
-  disabled = ( luaOlder "5.1");
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/busted-2.0.rc13-0.rockspec;
+      sha256 = "0hrvhg1324q5ra6cpjh1y3by6lrzs0ljah4jl48l8xlgw1z9z1q5";
+   }).outPath;
 
-  propagatedBuildInputs = [lua lua_cliargs luafilesystem luasystem dkjson say luassert lua-term penlight mediator_lua   ];
+   src =  fetchurl {
+      url    = https://github.com/Olivine-Labs/busted/archive/v2.0.rc13-0.tar.gz;
+      sha256 = "0m72bldn1r6j94ahcfmpaq1mmysrshf9qi9fjas7hpal0jp8ivvl";
+   };
 
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua lua_cliargs luafilesystem luasystem dkjson say luassert lua-term penlight mediator_lua  ];
   buildType="builtin";
 
   meta = {
@@ -987,18 +896,22 @@ busted = buildLuarocksPackage rec {
     };
   };
 };
-luassert = buildLuarocksPackage rec {
+luassert = buildLuarocksPackage {
   pname = "luassert";
-  version = "1.7.10-0";
+  version = "1.7.11-0";
 
-  src = fetchurl {
-    url    = http://luarocks.org/manifests/teto/luassert-1.7.10-0.src.rock;
-    sha256 = "03kd0zhpl2ir0r45z12bayvwahy8pbbcwk1vfphf0zx11ik84rss";
-  };
-  disabled = ( luaOlder "5.1");
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/luassert-1.7.11-0.rockspec;
+      sha256 = "12zgybcv8acjzvjdbxd1764s1vxbksxdv9fkvsymcsdmppxkbd0s";
+   }).outPath;
 
-  propagatedBuildInputs = [lua say   ];
+   src =  fetchurl {
+      url    = https://github.com/Olivine-Labs/luassert/archive/v1.7.11.tar.gz;
+      sha256 = "1vwq3wqj9cjyz9lnf1n38yhpcglr2h40v3n9096i8vcpmyvdb3ka";
+   };
 
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua say  ];
   buildType="builtin";
 
   meta = {
@@ -1009,17 +922,16 @@ luassert = buildLuarocksPackage rec {
     };
   };
 };
-coxpcall = buildLuarocksPackage rec {
+
+coxpcall = buildLuarocksPackage {
   pname = "coxpcall";
   version = "1.17.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/manifests/hisham/coxpcall-1.17.0-1.src.rock;
-    sha256 = "0n1jmda4g7x06458596bamhzhcsly6x0p31yp6q3jz4j11zv1zhi";
-  };
-
+  src =  fetchurl {
+      url    = https://luarocks.org/coxpcall-1.17.0-1.src.rock;
+      sha256 = "0n1jmda4g7x06458596bamhzhcsly6x0p31yp6q3jz4j11zv1zhi";
+   };
 
-  propagatedBuildInputs = [  ];
 
   buildType="builtin";
 
@@ -1031,20 +943,18 @@ coxpcall = buildLuarocksPackage rec {
     };
   };
 };
-lpeg = buildLuarocksPackage rec {
+
+
+lpeg = buildLuarocksPackage {
   pname = "lpeg";
   version = "1.0.1-1";
 
-  NIX_DEBUG=8;
-
-  src = fetchurl {
-    url    = https://luarocks.org/manifests/gvvaughan/lpeg-1.0.1-1.src.rock;
-    sha256 = "17ganb7sd4cd6l1zy00dr9717pcqngcn8wpafx7nki2m04gf76ql";
-  };
+  src =  fetchurl {
+      url    = https://luarocks.org/manifests/gvvaughan/lpeg-1.0.1-1.src.rock;
+      sha256 = "17ganb7sd4cd6l1zy00dr9717pcqngcn8wpafx7nki2m04gf76ql";
+   };
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64199565385e..86c61e5fba8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7883,12 +7883,19 @@ in
 
   # fork that adds the 'nix' command to luarocks
   luarocks-nix = luarocks.overrideAttrs(old: {
-    src = fetchFromGitHub {
-      owner = "teto";
-      repo = "luarocks";
-      rev = "d669e8e118e6ca8bff05f32dbc9e5589e6ac45d2";
-      sha256 = "1lay3905a5sx2a4y68lbys0913qs210hcj9kn2lbqinw86c1vyc3";
-    };
+    src = lib.cleanSource /home/teto/luarocks2;
+    # src = builtins.fetchGit {
+    #   url = https://github.com/teto/luarocks.git;
+    #   ref = "nix";
+    #   rev = "6dc10f339212131ccb16aa142bdf2de8994cc553";
+    # };
+
+    # src = fetchFromGitHub {
+    #   owner = "teto";
+    #   repo = "luarocks";
+    #   rev = "d669e8e118e6ca8bff05f32dbc9e5589e6ac45d2";
+    #   sha256 = "1lay3905a5sx2a4y68lbys0913qs210hcj9kn2lbqinw86c1vyc3";
+    # };
   });
 
 
