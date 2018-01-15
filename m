From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] there are problems with the lua hook
Date: Mon, 15 Jan 2018 15:53:06 +0000
Message-ID: <33903.patch.7159ddc6b0f7@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/7159ddc6b0f70664f36d283d1ddb8fdd38be9ab7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/lua.section.md       |    8 +-
 pkgs/development/interpreters/lua-5/5.1.nix   |   15 +-
 .../interpreters/lua-5/build-lua-package.nix  |    2 +-
 pkgs/development/lua-modules/default.nix      |   51 +
 .../lua-modules/generated-packages.nix        | 1041 +++++++++++++++++
 pkgs/development/lua-modules/overrides.nix    |  110 ++
 pkgs/top-level/all-packages.nix               |   16 +-
 pkgs/top-level/lua-generated-packages.nix     |   74 +-
 pkgs/top-level/lua-packages.nix               |   23 +-
 9 files changed, 1265 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/development/lua-modules/default.nix
 create mode 100644 pkgs/development/lua-modules/generated-packages.nix
 create mode 100644 pkgs/development/lua-modules/overrides.nix

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index acd75dc37825..b511601ea97e 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -155,9 +155,9 @@ Each interpreter has the following attributes:
 - `pkgs`. Set of Lua packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
 
 
-#### `buildLuaPackage` function
+#### `buildLuarocksPackage` function
 
-The `buildLuaPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-lua-package.nix`
+The `buildLuarocksPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-lua-package.nix`
 The following is an example:
 ```nix
 luaexpat = buildLuaPackage rec {
@@ -170,7 +170,7 @@ luaexpat = buildLuaPackage rec {
   };
   disabled = luaOlder "5.1";
 
-  propagatedBuildInputs = [lua   ];
+  propagatedBuildInputs = [ lua ];
 
   buildType="builtin";
 
@@ -184,7 +184,7 @@ luaexpat = buildLuaPackage rec {
 };
 ```
 
-The `buildLuaPackage` delegates most tasks to luarocks:
+The `buildLuarocksPackage` delegates most tasks to luarocks:
 
 * it adds `luarocks` as an unpacker for `src.rock` files (in fact zip files)
 * configurePhase` writes a temporary luarocks configuration file which location
diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
index 31032d0a327b..7ef9e7ddef24 100644
--- a/pkgs/development/interpreters/lua-5/5.1.nix
+++ b/pkgs/development/interpreters/lua-5/5.1.nix
@@ -2,8 +2,8 @@
 , hostPlatform, makeWrapper
 , lua-setup-hook, callPackage
 , self
-, getLuaPath, getLuaCPath
-, luaPackages, packageOverrides ? (self: super: {})
+# , luaPackages
+, packageOverrides ? (self: super: {})
 }:
 
 let
@@ -12,6 +12,8 @@ let
     sha256 = "11fcyb4q55p4p7kdb8yp85xlw8imy14kzamp2khvcyxss4vw8ipw";
     name = "lua-arch.patch";
   };
+   luaPackages = callPackage ../../lua-modules {lua=self; overrides=packageOverrides;};
+  # luaPackages = (callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;}) self ;
 in
 stdenv.mkDerivation rec {
   name = "lua-${version}";
@@ -23,6 +25,10 @@ stdenv.mkDerivation rec {
     sha256 = "2640fc56a795f29d28ef15e13c34a47e223960b0240e8cb0a82d9b0738695333";
   };
 
+  # helper functions for dealing with LUA_PATH and LUA_CPATH
+  LuaPathSearchPaths    = luaPackages.getLuaPath luaversion;
+  LuaCPathSearchPaths   = luaPackages.getLuaCPath luaversion;
+
   buildInputs = [ readline ];
 
   patches = (if stdenv.isDarwin then [ ./5.1.darwin.patch ] else [ dsoPatch ])
@@ -45,9 +51,7 @@ stdenv.mkDerivation rec {
     rmdir $out/{share,lib}/lua/5.1 $out/{share,lib}/lua
   '';
 
-  passthru = let
-    luaPackages = callPackage ../../../top-level/lua-packages.nix {lua=self; overrides=packageOverrides;};
-  in rec {
+  passthru = rec {
     buildEnv = callPackage ./wrapper.nix { lua=self;
     inherit (luaPackages) requiredLuaModules;
     };
@@ -68,6 +72,7 @@ stdenv.mkDerivation rec {
       for configuration, scripting, and rapid prototyping.
     '';
     license = stdenv.lib.licenses.mit;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
     hydraPlatforms = stdenv.lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index 71f83fa8041a..efbb449120ed 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -15,7 +15,7 @@ name ? "${attrs.pname}-${attrs.version}"
 , version
 
 # by default prefix `name` e.g. "lua5.2-${name}"
-, namePrefix ? "lua" + lua.majorVersion + "-"
+, namePrefix ? "lua" + lua.luaversion + "-"
 
 # Dependencies for building the package
 , buildInputs ? []
diff --git a/pkgs/development/lua-modules/default.nix b/pkgs/development/lua-modules/default.nix
new file mode 100644
index 000000000000..9ccf36579f09
--- /dev/null
+++ b/pkgs/development/lua-modules/default.nix
@@ -0,0 +1,51 @@
+# inspired by pkgs/development/haskell-modules/default.nix
+{ pkgs, stdenv, lib
+, lua
+
+, overrides ? (self: super: {})
+, initialPackages ? import ../../initial-packages.nix
+, nonLuarocksPackages ? import ./non-luarocks-packages.nix
+, configurationCommon ? import ./overrides.nix
+}:
+
+let
+
+  inherit (lib) extends makeExtensible;
+  # inherit (haskellLib) makePackageSet;
+
+  # luarocks ?
+  # luaPackages = pkgs.callPackage makePackageSet {
+  #   package-set = initialPackages;
+  #   inherit stdenv haskellLib ghc buildHaskellPackages extensible-self all-cabal-hashes;
+  # };
+
+# # Applying this to an attribute set will cause nix-env to look
+  # # inside the set for derivations.
+  # recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
+
+  # recurseIntoAttrs
+  initialPackages = (pkgs.callPackage ../../top-level/lua-packages.nix {
+    inherit lua;
+    # inherit buildLuaPackage;
+  });
+
+  commonConfiguration = configurationCommon { inherit pkgs; };
+  # nixConfiguration = configurationNix { inherit pkgs haskellLib; };
+
+  generatedPackages = pkgs.callPackage ./generated-packages.nix { };
+  # generatedPackages = if (builtins.pathExists ./generated-packages.nix) then
+  #       pkgs.callPackage ./generated-packages.nix { } else (self: super: {});
+
+  extensible-self = makeExtensible
+    (extends overrides
+        (extends commonConfiguration
+          (extends generatedPackages
+              # (extends nonLuarocksPackages
+              initialPackages
+              )
+          )
+    )
+          ;
+in
+  extensible-self
+  # initialPackages
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
new file mode 100644
index 000000000000..b6d9066ce78e
--- /dev/null
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -0,0 +1,1041 @@
+/* pkgs/development/lua-modules/generated-packages.nix is an auto-generated file -- DO NOT EDIT!
+Regenerate it with:
+nixpkgs$ maintainers/scripts/update-luarocks-packages.sh pkgs/development/lua-modules/generated-packages.nix
+*/
+{
+# , lua
+stdenv
+, fetchurl
+, pkgs
+# haskell defines packages through
+# , callPackage
+# , buildLuarocksPackage # replaced with self ?
+} @ args:
+self: super:
+with self;
+{
+ansicolors = buildLuarocksPackage rec {
+  pname = "ansicolors";
+  version = "1.0.2-3";
+
+  src = fetchurl {
+    url    = https://luarocks.org/ansicolors-1.0.2-3.src.rock;
+    sha256 = "1mhmr090y5394x1j8p44ws17sdwixn5a0r4i052bkfgk3982cqfz";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/kikito/ansicolors.lua";
+    description="Library for color Manipulation.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+argparse = buildLuarocksPackage rec {
+  pname = "argparse";
+  version = "0.6.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/argparse-0.6.0-1.src.rock;
+    sha256 = "10ic5wppyghd1lmgwgl0lb40pv8z9fi9i87080axxg8wsr19y0p4";
+  };
+    external_deps = [ ];
+
+    propagatedBuildInputs = [lua   ] ++  external_deps;
+
+  buildType="builtin";
+
+  meta = {
+    homepage = https://github.com/mpeterv/argparse;
+    description="A feature-rich command-line argument parser";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+basexx = buildLuarocksPackage rec {
+  pname = "basexx";
+  version = "0.4.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/basexx-0.4.0-1.src.rock;
+    sha256 = "1px8yrxg1qkk3kzdqj3siry742jdv4ysp2dmicxi15mkynqpjlzz";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/aiq/basexx";
+    description="A base2, base16, base32, base64 and base85 library for Lua";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+cqueues = buildLuarocksPackage rec {
+  pname = "cqueues";
+  version = "20171014.52-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/cqueues-20171014.52-0.src.rock;
+    sha256 = "0q3iy1ja20nq2sn2n6badzhjq5kni86pfc09n5g2c46q9ja3vfzx";
+  };
+  disabled = ( lua.luaversion != "5.2");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="make";
+
+  meta = {
+    homepage = "http://25thandclement.com/~william/projects/cqueues.html";
+    description="Continuation Queues: Embeddable asynchronous networking, threading, and notification framework for Lua on Unix.";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+dkjson = buildLuarocksPackage rec {
+  pname = "dkjson";
+  version = "2.5-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/dkjson-2.5-2.src.rock;
+    sha256 = "1qy9bzqnb9pf9d48hik4iq8h68aw3270kmax7mmpvvpw7kkyp483";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://dkolf.de/src/dkjson-lua.fsl/";
+    description="David Kolf's JSON module for Lua";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+fifo = buildLuarocksPackage rec {
+  pname = "fifo";
+  version = "0.2-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/fifo-0.2-0.src.rock;
+    sha256 = "082c5g1m8brnsqj5gnjs65bm7z50l6b05cfwah14lqaqsr5a5pjk";
+  };
+
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/daurnimator/fifo.lua";
+    description="A lua library/'class' that implements a FIFO";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lgi = buildLuarocksPackage rec {
+  pname = "lgi";
+  version = "0.9.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lgi-0.9.2-1.src.rock;
+    sha256 = "07ajc5pdavp785mdyy82n0w6d592n96g95cvq025d6i0bcm2cypa";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="make";
+
+  meta = {
+    homepage = "http://github.com/pavouk/lgi";
+    description="Lua bindings to GObject libraries";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lpeg_patterns = buildLuarocksPackage rec {
+  pname = "lpeg_patterns";
+  version = "0.5-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lpeg_patterns-0.5-0.src.rock;
+    sha256 = "0mlw4nayrsdxrh98i26avz5i4170a9brciybw88kks496ra36v8f";
+  };
+
+
+  propagatedBuildInputs = [lua lpeg   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/daurnimator/lpeg_patterns/archive/v0.5.zip";
+    description="a collection of LPEG patterns";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+lpty = buildLuarocksPackage rec {
+  pname = "lpty";
+  version = "1.2.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lpty-1.2.2-1.src.rock;
+    sha256 = "1vxvsjgjfirl6ranz6k4q4y2dnxqh72bndbk400if22x8lqbkxzm";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="make";
+
+  meta = {
+    homepage = "http://www.tset.de/lpty/";
+    description="A simple facility for lua to control other programs via PTYs.";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+lrexlib-gnu = buildLuarocksPackage rec {
+  pname = "lrexlib-gnu";
+  version = "2.9.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lrexlib-gnu-2.9.0-1.src.rock;
+    sha256 = "036rda4rji1pbnbxk1nzjy5zmigdsiacqbzrbvciwq3lrxa2j5s2";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://github.com/rrthomas/lrexlib";
+    description="Regular expression library binding (GNU flavour).";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lrexlib-posix = buildLuarocksPackage rec {
+  pname = "lrexlib-posix";
+  version = "2.9.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lrexlib-posix-2.9.0-1.src.rock;
+    sha256 = "0ifpybf4m94g1nk70l0f5m45gph0rbp5wrxrl1hnw8ibv3mc1b1r";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://github.com/rrthomas/lrexlib";
+    description="Regular expression library binding (POSIX flavour).";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+ltermbox = buildLuarocksPackage rec {
+  pname = "ltermbox";
+  version = "0.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/ltermbox-0.2-1.src.rock;
+    sha256 = "08jqlmmskbi1ml1i34dlmg6hxcs60nlm32dahpxhcrgjnfihmyn8";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://code.google.com/p/termbox";
+    description="A termbox library package";
+    license = {
+      fullName = "New BSD License";
+    };
+  };
+};
+lua-cjson = buildLuarocksPackage rec {
+  pname = "lua-cjson";
+  version = "2.1.0.6-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-cjson-2.1.0.6-1.src.rock;
+    sha256 = "0dqqkn0aygc780kiq2lbydb255r8is7raf7md0gxdjcagp8afps5";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.kyne.com.au/~mark/software/lua-cjson.php";
+    description="A fast JSON encoding/parsing module";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+lua-cmsgpack = buildLuarocksPackage rec {
+  pname = "lua-cmsgpack";
+  version = "0.3-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-cmsgpack-0.3-2.src.rock;
+    sha256 = "062nk6y99d24qhahwp9ss4q2xhrx40djpl4vgbpmjs8wv0ds84di";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://github.com/antirez/lua-cmsgpack";
+    description="MessagePack C implementation and bindings for Lua 5.1";
+    license = {
+      fullName = "Two-clause BSD";
+    };
+  };
+};
+lua_cliargs = buildLuarocksPackage rec {
+  pname = "lua_cliargs";
+  version = "3.0-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua_cliargs-3.0-2.src.rock;
+    sha256 = "0qqdnw00r16xbyqn4w1xwwpg9i9ppc3c1dcypazjvdxaj899hy9w";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/amireh/lua_cliargs";
+    description="A command-line argument parser.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+lua-iconv = buildLuarocksPackage rec {
+  pname = "lua-iconv";
+  version = "7-3";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-iconv-7-3.src.rock;
+    sha256 = "03xibhcqwihyjhxnzv367q4bfmzmffxl49lmjsq77g0prw8v0q83";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://ittner.github.com/lua-iconv/";
+    description="Lua binding to the iconv";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua-term = buildLuarocksPackage rec {
+  pname = "lua-term";
+  version = "0.3-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-term-0.3-1.src.rock;
+    sha256 = "1bxfaskb30hpcaz8jmv5mshp56dgxlc2bm6fgf02z556cdy3kapm";
+  };
+
+
+  propagatedBuildInputs = [  ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/hoelzro/lua-term";
+    description="Terminal functions for Lua";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lua-zlib = buildLuarocksPackage rec {
+  pname = "lua-zlib";
+  version = "1.2-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/lua-zlib-1.2-0.src.rock;
+    sha256 = "0qa0vnx45nxdj6fqag6fr627zsnd2bmrr9bdbm8jv6lcnyi6nhs2";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/brimworks/lua-zlib";
+    description="Simple streaming interface to zlib for Lua.";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luacheck = buildLuarocksPackage rec {
+  pname = "luacheck";
+  version = "0.23.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luacheck-0.23.0-1.src.rock;
+    sha256 = "0akj61c7k1na2mggsckvfn9a3ljfp4agnmr9gp3mac4vin99a1cl";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua argparse luafilesystem   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/mpeterv/luacheck";
+    description="A static analyzer and a linter for Lua";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luadbi = buildLuarocksPackage rec {
+  pname = "luadbi";
+  version = "0.6-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luadbi-0.6-2.src.rock;
+    sha256 = "1hil1h5yi44avjsvmhmvmgma2yl6yvkagxxvsvgpsdmp8jvn6gvj";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/mwild1/luadbi";
+    description="Database abstraction layer";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luaexpat = buildLuarocksPackage rec {
+  pname = "luaexpat";
+  version = "1.3.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaexpat-1.3.0-1.src.rock;
+    sha256 = "15jqz5q12i9zvjyagzwz2lrpzya64mih8v1hxwr0wl2gsjh86y5a";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.keplerproject.org/luaexpat/";
+    description="XML Expat parsing";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luaffi = buildLuarocksPackage rec {
+  pname = "luaffi";
+  version = "scm-1";
+
+  src = fetchurl {
+    url    = http://luarocks.org/dev/luaffi-scm-1.src.rock;
+    sha256 = "0dia66w8sgzw26bwy36gzyb2hyv7kh9n95lh5dl0158rqa6fsf26";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/facebook/luaffifb";
+    description="FFI library for calling C functions from lua";
+    license = {
+      fullName = "BSD";
+    };
+  };
+};
+luaevent = buildLuarocksPackage rec {
+  pname = "luaevent";
+  version = "0.4.4-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaevent-0.4.4-1.src.rock;
+    sha256 = "0yabg93m857mrnwyzxvpzx0jmlg8zdm0q1s3nmgrya1pmvzsz67g";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/harningt/luaevent";
+    description="libevent binding for Lua";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luabitop = buildLuarocksPackage rec {
+  pname = "luabitop";
+  version = "1.0.1-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luabitop-1.0.1-1.src.rock;
+    sha256 = "18w7ibgrpws6k449x14rmlir9j39wizykwxd446a3cakphjcs55x";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="module";
+
+  meta = {
+    homepage = "http://bitop.luajit.org/";
+    description="Lua Bit Operations Module";
+    license = {
+      fullName = "MIT/X license";
+    };
+  };
+};
+luasocket = buildLuarocksPackage rec {
+  pname = "luasocket";
+  version = "3.0rc1-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luasocket-3.0rc1-2.src.rock;
+    sha256 = "1isin9m40ixpqng6ds47skwa4zxrc6w8blza8gmmq566w6hz50iq";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://luaforge.net/projects/luasocket/";
+    description="Network support for the Lua language";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luasec = buildLuarocksPackage rec {
+  pname = "luasec";
+  version = "0.7-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luasec-0.7-1.src.rock;
+    sha256 = "02hbrwhfdsjw0y363b1399rdxk1jfhbqf0gnrcphpw0jlwxihgiq";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua luasocket   ];
+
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
+luafilesystem = buildLuarocksPackage rec {
+  pname = "luafilesystem";
+  version = "1.7.0-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luafilesystem-1.7.0-2.src.rock;
+    sha256 = "0xhmd08zklsgpnpjr9rjipah35fbs8jd4v4va36xd8bpwlvx9rk5";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "git://github.com/keplerproject/luafilesystem";
+    description="File System Library for the Lua Programming Language";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luaposix = buildLuarocksPackage rec {
+  pname = "luaposix";
+  version = "34.0.4-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luaposix-34.0.4-1.src.rock;
+    sha256 = "0yrm5cn2iyd0zjd4liyj27srphvy0gjrjx572swar6zqr4dwjqp2";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [bit32 lua std_normalize   ];
+
+  buildType="command";
+
+  meta = {
+    homepage = "http://github.com/luaposix/luaposix/";
+    description="Lua bindings for POSIX";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+luazip = buildLuarocksPackage rec {
+  pname = "luazip";
+  version = "1.2.7-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luazip-1.2.7-1.src.rock;
+    sha256 = "1yprlr1ap6bhshhy88qfphmmyg9zp1py2hj2158iw6vsva0fk03l";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/mpeterv/luazip";
+    description="Library for reading files inside zip files";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+luuid = buildLuarocksPackage rec {
+  pname = "luuid";
+  version = "20120509-2";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luuid-20120509-2.src.rock;
+    sha256 = "08q54x0m51w89np3n117h2a153wsgv3qayabd8cz6i55qm544hkg";
+  };
+  disabled = ( luaOlder "5.2") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/#luuid";
+    description="A library for UUID generation";
+    license = {
+      fullName = "Public domain";
+    };
+  };
+};
+http = buildLuarocksPackage rec {
+  pname = "http";
+  version = "0.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/http-0.2-1.src.rock;
+    sha256 = "0i85rw2jq6rnqh3qjzvgjcix15spif3zza9z0x7rr2jcnsz999ir";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua compat53 bit32 cqueues luaossl basexx lpeg lpeg_patterns fifo   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/daurnimator/lua-http";
+    description="HTTP library for Lua";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+penlight = buildLuarocksPackage rec {
+  pname = "penlight";
+  version = "1.3.1-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/penlight-1.3.1-1.src.rock;
+    sha256 = "10w7yf1n3nrr5ima9aggs9zd7mwiynb29df4vl2qb6ca0p2zrihk";
+  };
+
+
+  propagatedBuildInputs = [luafilesystem   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://stevedonovan.github.com/Penlight";
+    description="Lua utility libraries loosely based on the Python standard libraries";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+say = buildLuarocksPackage rec {
+  pname = "say";
+  version = "1.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/say-1.2-1.src.rock;
+    sha256 = "0x367gyfzdv853ag2bbg5a2hsis4i9ryhb5brxp9gh136in5wjcw";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/busted/";
+    description="Lua String Hashing/Indexing Library";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+std_normalize = buildLuarocksPackage rec {
+  pname = "std.normalize";
+  version = "2.0.2-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/std.normalize-2.0.2-1.src.rock;
+    sha256 = "0yn60zqnxflhhlv6xk6w0ifdfxk1qcg8gq1wnrrbwsxwpipsrfjh";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
+
+  propagatedBuildInputs = [lua std__debug   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://lua-stdlib.github.io/normalize";
+    description="Normalized Lua Functions";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+std__debug = buildLuarocksPackage rec {
+  pname = "std._debug";
+  version = "1.0.1-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/std._debug-1.0.1-1.src.rock;
+    sha256 = "1qkcc5rph3ns9mzrfsa1671pb3hzbzfnaxvyw7zdly2b7ll88svz";
+  };
+  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.5");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://lua-stdlib.github.io/_debug";
+    description="Debug Hints Library";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+inspect = buildLuarocksPackage {
+  pname = "inspect";
+  version = "3.1.1-0";
+
+   src =  fetchurl {
+    url    = https://luarocks.org/inspect-3.1.1-0.src.rock;
+    sha256 = "0k4g9ahql83l4r2bykfs6sacf9l1wdpisav2i0z55fyfcdv387za";
+  };
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/kikito/inspect.lua";
+    description="Lua table visualizer, ideal for debugging";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+# luv = buildLuarocksPackage rec {
+#   pname = "luv";
+#   version = "1.22.0-0";
+
+#   src = fetchurl {
+#     url    = https://luarocks.org/luv-1.22.0-0.src.rock;
+#     sha256 = "0n58658f4kmfpmwmdmd2jvh60qgxqap982cf5cpsk4x6lilwxqmr";
+#   };
+#   disabled = ( luaOlder "5.1");
+
+#   propagatedBuildInputs = [lua pkgs.libuv];
+
+#   buildType="cmake";
+
+#   meta = {
+#     homepage = "https://github.com/luvit/luv";
+#     description="Bare libuv bindings for lua";
+#     license = {
+#       fullName = "Apache 2.0";
+#     };
+#   };
+# };
+
+# this is the version generated by our newer code !
+luv = buildLuarocksPackage {
+  pname = "luv";
+  version = "1.22.0-1";
+
+  srcs = [
+      (fetchurl {
+    url    = https://luarocks.org/luv-1.22.0-1.rockspec;
+    sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
+  }) (fetchurl {
+    url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
+    sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
+  })  ];
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua pkgs.libuv ];
+
+  NIX_DEBUG=8;
+  buildType="cmake";
+
+  meta = {
+    homepage = "https://github.com/luvit/luv";
+    description="Bare libuv bindings for lua";
+    license = {
+      fullName = "Apache 2.0";
+    };
+  };
+};
+
+
+
+luasystem = buildLuarocksPackage rec {
+  pname = "luasystem";
+  version = "0.2.1-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luasystem-0.2.1-0.src.rock;
+    sha256 = "091xmp8cijgj0yzfsjrn7vljwznjnjn278ay7z9pjwpwiva0diyi";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/luasystem/";
+    description="Platform independent system calls for Lua.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+mediator_lua = buildLuarocksPackage rec {
+  pname = "mediator_lua";
+  version = "1.1.2-0";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/mediator_lua-1.1.2-0.src.rock;
+    sha256 = "18j49vvs94yfk4fw0xsq4v3j4difr6c99gfba0kxairmcqamd1if";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/mediator_lua/";
+    description="Event handling through channels";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+mpack = buildLuarocksPackage rec {
+  pname = "mpack";
+  version = "1.0.7-0";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/mpack-1.0.7-0.src.rock;
+    sha256 = "0nq4ixaminkc7fwfpivysyv0al3j5dffsvgdrnwnqdg3w7jgfbw7";
+  };
+
+
+  propagatedBuildInputs = [  ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/libmpack/libmpack-lua/releases/download/1.0.7/libmpack-lua-1.0.7.tar.gz";
+    description="Lua binding to libmpack";
+    license = {
+      fullName = "MIT";
+    };
+  };
+};
+nvim-client = buildLuarocksPackage rec {
+  pname = "nvim-client";
+  version = "0.1.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/nvim-client-0.1.0-1.src.rock;
+    sha256 = "1p57mrvm0ny3yi5cydr3z9qwzyg124rjp5w7vdflf2i23z39mkma";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua mpack luv coxpcall   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "https://github.com/neovim/lua-client/archive/0.1.0-1.tar.gz";
+    description="Lua client to Nvim";
+    license = {
+      fullName = "Apache";
+    };
+  };
+};
+busted = buildLuarocksPackage rec {
+  pname = "busted";
+  version = "2.0.rc12-1";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/busted-2.0.rc12-1.src.rock;
+    sha256 = "18fzdc7ww4nxwinnw9ah5hi329ghrf0h8xrwcy26lk9qcs9n079z";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua lua_cliargs luafilesystem luasystem dkjson say luassert lua-term penlight mediator_lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/busted/";
+    description="Elegant Lua unit testing.";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+luassert = buildLuarocksPackage rec {
+  pname = "luassert";
+  version = "1.7.10-0";
+
+  src = fetchurl {
+    url    = http://luarocks.org/manifests/teto/luassert-1.7.10-0.src.rock;
+    sha256 = "03kd0zhpl2ir0r45z12bayvwahy8pbbcwk1vfphf0zx11ik84rss";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua say   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://olivinelabs.com/busted/";
+    description="Lua Assertions Extension";
+    license = {
+      fullName = "MIT <http://opensource.org/licenses/MIT>";
+    };
+  };
+};
+coxpcall = buildLuarocksPackage rec {
+  pname = "coxpcall";
+  version = "1.17.0-1";
+
+  src = fetchurl {
+    url    = https://luarocks.org/manifests/hisham/coxpcall-1.17.0-1.src.rock;
+    sha256 = "0n1jmda4g7x06458596bamhzhcsly6x0p31yp6q3jz4j11zv1zhi";
+  };
+
+
+  propagatedBuildInputs = [  ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://keplerproject.github.io/coxpcall";
+    description="Coroutine safe xpcall and pcall";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+lpeg = buildLuarocksPackage rec {
+  pname = "lpeg";
+  version = "1.0.1-1";
+
+  NIX_DEBUG=8;
+
+  src = fetchurl {
+    url    = https://luarocks.org/manifests/gvvaughan/lpeg-1.0.1-1.src.rock;
+    sha256 = "17ganb7sd4cd6l1zy00dr9717pcqngcn8wpafx7nki2m04gf76ql";
+  };
+  disabled = ( luaOlder "5.1");
+
+  propagatedBuildInputs = [lua   ];
+
+  buildType="builtin";
+
+  meta = {
+    homepage = "http://www.inf.puc-rio.br/~roberto/lpeg.html";
+    description="Parsing Expression Grammars For Lua";
+    license = {
+      fullName = "MIT/X11";
+    };
+  };
+};
+}
+/* GENERATED */
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
new file mode 100644
index 000000000000..a2fb465f3cf2
--- /dev/null
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -0,0 +1,110 @@
+{ pkgs, ... }@args:
+self: super:
+# can't we do without the rec ? there ?
+# in haskell/configuration-common. il y a haskellLib instead
+with self; with pkgs;
+# TODO
+{
+  ##########################################3
+  #### fixes for generated packages
+  ##########################################3
+  # TODO include this only when super exist ?
+
+  lgi = super.lgi.overrideAttrs(oa: {
+    nativeBuildInputs = [ pkgconfig ];
+    buildInputs = oa.buildInputs ++ [ glib gobjectIntrospection];
+    patches = [
+        (fetchpatch {
+            name = "lgi-find-cairo-through-typelib.patch";
+            url = "https://github.com/psychon/lgi/commit/46a163d9925e7877faf8a4f73996a20d7cf9202a.patch";
+            sha256 = "0gfvvbri9kyzhvq3bvdbj2l6mwvlz040dk4mrd5m9gz79f7w109c";
+        })
+    ];
+  });
+
+  ltermbox = super.ltermbox.override( {
+    disabled = !isLua51 || isLuaJIT;
+  });
+
+  luazip = super.luazip.overrideAttrs(old: {
+    buildInputs = old.buildInputs ++ [ zziplib ];
+  });
+
+  lua-cmsgpack = super.lua-cmsgpack.override({
+    # TODO this should work with luajit once we fix luajit headers ?
+    # TODO won't work, the disabled needs to be be on the override
+    disabled = (!isLua51) || isLuaJIT;
+  });
+
+  luazlib=lua-zlib;
+  lua-zlib = super.lua-zlib.override({
+    buildInputs = [ pkgs.zlib.dev ];
+    disabled=luaOlder "5.1" || luaAtLeast "5.4";
+  });
+
+  lua-iconv = super.lua-iconv.override({
+    buildInputs = [ libiconv ];
+    disabled=!isLua51;
+  });
+  luaexpat = super.luaexpat.override({
+    buildInputs = [ expat.dev ];
+    disabled=isLuaJIT;
+  });
+  luaevent = super.luaevent.override({
+    buildInputs = [ libevent.dev libevent ];
+    extraConfig=''
+      variables={
+        EVENT_INCDIR="${libevent.dev}/include";
+        EVENT_LIBDIR="${libevent}/lib";
+      }
+      '';
+    disabled= luaOlder "5.1" || luaAtLeast "5.4" || isLuaJIT;
+  });
+  lrexlib-posix = super.lrexlib-posix.override({
+    buildInputs = [ glibc.dev ];
+  });
+  lrexlib-gnu = super.lrexlib-gnu.override({
+    buildInputs = [ gnulib ];
+  });
+  lua-cjson = super.lua-cjson.override({
+    disabled=isLuaJIT;
+  });
+  cjson = lua-cjson;
+  luadbi = super.luadbi.override({
+    buildInputs = [ mysql.connector-c postgresql sqlite ];
+  });
+  luasec = super.luasec.override({
+    extraConfig=''
+      variables={
+        OPENSSL_INCDIR="${openssl.dev}/include";
+        OPENSSL_LIBDIR="${openssl.out}/lib";
+      }
+      '';
+  });
+  cqueues = super.cqueues.override({
+    nativeBuildInputs = [ gnum4 ];
+    buildInputs = [ openssl ];
+    extraConfig=''
+      variables={
+        CRYPTO_INCDIR="${openssl.dev}/include";
+        CRYPTO_LIBDIR="${openssl.out}/lib";
+        OPENSSL_INCDIR="${openssl.dev}/include";
+        OPENSSL_LIBDIR="${openssl.out}/lib";
+      }
+      '';
+  });
+
+  luv = super.luv.overrideAttrs(oa: {
+    propagatedBuildInputs = oa.propagatedBuildInputs ++ [pkgs.libuv ];
+  });
+
+  busted = super.busted.overrideAttrs(oa: {
+    postInstall = ''
+      install -D completions/zsh/_busted $out/share/zsh/site-functions/_busted
+    '';
+  });
+
+  # for backwards compatibility
+  std._debug = super.std__debug;
+  std._normalize = super.std__normalize;
+ }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2aa865b34718..e0980cb28c1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7828,34 +7828,26 @@ in
   # don't add ./?.lua or if you do it change the checks
   # else every folder is going to be added and generate
   # "/bin/tar: Argument list too long'
-  getLuaPath = majorVersion: [
-     "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
-    "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
-  ];
-  getLuaCPath = majorVersion: [
-     "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
-  ];
   lua5_1 = callPackage ../development/interpreters/lua-5/5.1.nix {
     self = lua5_1;
-    inherit getLuaPath getLuaCPath;
   };
   lua5_2 = callPackage ../development/interpreters/lua-5/5.2.nix {
     self = lua5_2;
-    inherit getLuaPath getLuaCPath;
+    # inherit getLuaPath getLuaCPath;
   };
   lua5_2_compat = callPackage ../development/interpreters/lua-5/5.2.nix {
     compat = true;
     self = lua5_2;
-    inherit getLuaPath getLuaCPath;
+    # inherit getLuaPath getLuaCPath;
   };
   lua5_3 = callPackage ../development/interpreters/lua-5/5.3.nix {
     self = lua5_3;
-    inherit getLuaPath getLuaCPath;
+    # inherit getLuaPath getLuaCPath;
   };
   lua5_3_compat = callPackage ../development/interpreters/lua-5/5.3.nix {
     compat = true;
     self = lua5_3;
-    inherit getLuaPath getLuaCPath;
+    # inherit getLuaPath getLuaCPath;
   };
   lua5 = lua5_2_compat;
   lua = lua5;
diff --git a/pkgs/top-level/lua-generated-packages.nix b/pkgs/top-level/lua-generated-packages.nix
index 4a063a8e8a27..6e4eb1e2705b 100644
--- a/pkgs/top-level/lua-generated-packages.nix
+++ b/pkgs/top-level/lua-generated-packages.nix
@@ -5,7 +5,7 @@ nixpkgs$ maintainers/scripts/update-luarocks-packages.sh pkgs/top-level/lua-gene
 {
 self
 , lua
-, buildLuaPackage
+, buildLuarocksPackage
 , stdenv
 , fetchurl
 , luaAtLeast
@@ -16,7 +16,7 @@ self
 } @ args:
 with self;
 rec {
-lrexlib-posix = buildLuaPackage rec {
+lrexlib-posix = buildLuarocksPackage rec {
   pname = "lrexlib-posix";
   version = "2.9.0-1";
 
@@ -38,7 +38,7 @@ lrexlib-posix = buildLuaPackage rec {
     };
   };
 };
-luaevent = buildLuaPackage rec {
+luaevent = buildLuarocksPackage rec {
   pname = "luaevent";
   version = "0.4.4-1";
 
@@ -60,7 +60,7 @@ luaevent = buildLuaPackage rec {
     };
   };
 };
-coxpcall = buildLuaPackage rec {
+coxpcall = buildLuarocksPackage rec {
   pname = "coxpcall";
   version = "1.17.0-1";
 
@@ -82,7 +82,7 @@ coxpcall = buildLuaPackage rec {
     };
   };
 };
-std__debug = buildLuaPackage rec {
+std__debug = buildLuarocksPackage rec {
   pname = "std._debug";
   version = "1.0-1";
 
@@ -104,7 +104,7 @@ std__debug = buildLuaPackage rec {
     };
   };
 };
-luv = buildLuaPackage rec {
+luv = buildLuarocksPackage rec {
   pname = "luv";
   version = "1.9.1-1";
 
@@ -126,7 +126,7 @@ luv = buildLuaPackage rec {
     };
   };
 };
-nvim-client = buildLuaPackage rec {
+nvim-client = buildLuarocksPackage rec {
   pname = "nvim-client";
   version = "0.0.1-26";
 
@@ -148,7 +148,7 @@ nvim-client = buildLuaPackage rec {
     };
   };
 };
-lrexlib-gnu = buildLuaPackage rec {
+lrexlib-gnu = buildLuarocksPackage rec {
   pname = "lrexlib-gnu";
   version = "2.9.0-1";
 
@@ -170,7 +170,7 @@ lrexlib-gnu = buildLuaPackage rec {
     };
   };
 };
-lpeg = buildLuaPackage rec {
+lpeg = buildLuarocksPackage rec {
   pname = "lpeg";
   version = "1.0.1-1";
 
@@ -192,7 +192,7 @@ lpeg = buildLuaPackage rec {
     };
   };
 };
-luasystem = buildLuaPackage rec {
+luasystem = buildLuarocksPackage rec {
   pname = "luasystem";
   version = "0.2.1-0";
 
@@ -214,7 +214,7 @@ luasystem = buildLuaPackage rec {
     };
   };
 };
-luadbi = buildLuaPackage rec {
+luadbi = buildLuarocksPackage rec {
   pname = "luadbi";
   version = "0.6-2";
 
@@ -236,7 +236,7 @@ luadbi = buildLuaPackage rec {
     };
   };
 };
-lua-iconv = buildLuaPackage rec {
+lua-iconv = buildLuarocksPackage rec {
   pname = "lua-iconv";
   version = "7-3";
 
@@ -258,7 +258,7 @@ lua-iconv = buildLuaPackage rec {
     };
   };
 };
-lua-cmsgpack = buildLuaPackage rec {
+lua-cmsgpack = buildLuarocksPackage rec {
   pname = "lua-cmsgpack";
   version = "0.3-2";
 
@@ -280,7 +280,7 @@ lua-cmsgpack = buildLuaPackage rec {
     };
   };
 };
-luaffi = buildLuaPackage rec {
+luaffi = buildLuarocksPackage rec {
   pname = "luaffi";
   version = "scm-1";
 
@@ -302,7 +302,7 @@ luaffi = buildLuaPackage rec {
     };
   };
 };
-std_normalize = buildLuaPackage rec {
+std_normalize = buildLuarocksPackage rec {
   pname = "std.normalize";
   version = "2.0.2-1";
 
@@ -324,7 +324,7 @@ std_normalize = buildLuaPackage rec {
     };
   };
 };
-lua-term = buildLuaPackage rec {
+lua-term = buildLuarocksPackage rec {
   pname = "lua-term";
   version = "0.3-1";
 
@@ -346,7 +346,7 @@ lua-term = buildLuaPackage rec {
     };
   };
 };
-lua_cliargs = buildLuaPackage rec {
+lua_cliargs = buildLuarocksPackage rec {
   pname = "lua_cliargs";
   version = "3.0-1";
 
@@ -368,7 +368,7 @@ lua_cliargs = buildLuaPackage rec {
     };
   };
 };
-say = buildLuaPackage rec {
+say = buildLuarocksPackage rec {
   pname = "say";
   version = "1.2-1";
 
@@ -390,7 +390,7 @@ say = buildLuaPackage rec {
     };
   };
 };
-lpty = buildLuaPackage rec {
+lpty = buildLuarocksPackage rec {
   pname = "lpty";
   version = "1.2.2-1";
 
@@ -412,7 +412,7 @@ lpty = buildLuaPackage rec {
     };
   };
 };
-luaposix = buildLuaPackage rec {
+luaposix = buildLuarocksPackage rec {
   pname = "luaposix";
   version = "34.0.4-1";
 
@@ -434,7 +434,7 @@ luaposix = buildLuaPackage rec {
     };
   };
 };
-lua-cjson = buildLuaPackage rec {
+lua-cjson = buildLuarocksPackage rec {
   pname = "lua-cjson";
   version = "2.1.0-1";
 
@@ -456,7 +456,7 @@ lua-cjson = buildLuaPackage rec {
     };
   };
 };
-dkjson = buildLuaPackage rec {
+dkjson = buildLuarocksPackage rec {
   pname = "dkjson";
   version = "2.5-2";
 
@@ -478,7 +478,7 @@ dkjson = buildLuaPackage rec {
     };
   };
 };
-busted = buildLuaPackage rec {
+busted = buildLuarocksPackage rec {
   pname = "busted";
   version = "2.0.rc12-1";
 
@@ -500,7 +500,7 @@ busted = buildLuaPackage rec {
     };
   };
 };
-mpack = buildLuaPackage rec {
+mpack = buildLuarocksPackage rec {
   pname = "mpack";
   version = "1.0.7-0";
 
@@ -522,7 +522,7 @@ mpack = buildLuaPackage rec {
     };
   };
 };
-luassert = buildLuaPackage rec {
+luassert = buildLuarocksPackage rec {
   pname = "luassert";
   version = "1.7.10-0";
 
@@ -544,7 +544,7 @@ luassert = buildLuaPackage rec {
     };
   };
 };
-ltermbox = buildLuaPackage rec {
+ltermbox = buildLuarocksPackage rec {
   pname = "ltermbox";
   version = "0.2-1";
 
@@ -566,7 +566,7 @@ ltermbox = buildLuaPackage rec {
     };
   };
 };
-luafilesystem = buildLuaPackage rec {
+luafilesystem = buildLuarocksPackage rec {
   pname = "luafilesystem";
   version = "1.7.0-2";
 
@@ -588,7 +588,7 @@ luafilesystem = buildLuaPackage rec {
     };
   };
 };
-luaexpat = buildLuaPackage rec {
+luaexpat = buildLuarocksPackage rec {
   pname = "luaexpat";
   version = "1.3.0-1";
 
@@ -610,7 +610,7 @@ luaexpat = buildLuaPackage rec {
     };
   };
 };
-mediator_lua = buildLuaPackage rec {
+mediator_lua = buildLuarocksPackage rec {
   pname = "mediator_lua";
   version = "1.1.2-0";
 
@@ -632,7 +632,7 @@ mediator_lua = buildLuaPackage rec {
     };
   };
 };
-luacheck = buildLuaPackage rec {
+luacheck = buildLuarocksPackage rec {
   pname = "luacheck";
   version = "0.21.2-1";
 
@@ -654,7 +654,7 @@ luacheck = buildLuaPackage rec {
     };
   };
 };
-lua-zlib = buildLuaPackage rec {
+lua-zlib = buildLuarocksPackage rec {
   pname = "lua-zlib";
   version = "1.2-0";
 
@@ -676,7 +676,7 @@ lua-zlib = buildLuaPackage rec {
     };
   };
 };
-ansicolors = buildLuaPackage rec {
+ansicolors = buildLuarocksPackage rec {
   pname = "ansicolors";
   version = "1.0.2-3";
 
@@ -698,7 +698,7 @@ ansicolors = buildLuaPackage rec {
     };
   };
 };
-penlight = buildLuaPackage rec {
+penlight = buildLuarocksPackage rec {
   pname = "penlight";
   version = "1.3.1-1";
 
@@ -720,7 +720,7 @@ penlight = buildLuaPackage rec {
     };
   };
 };
-luuid = buildLuaPackage rec {
+luuid = buildLuarocksPackage rec {
   pname = "luuid";
   version = "20120509-2";
 
@@ -742,7 +742,7 @@ luuid = buildLuaPackage rec {
     };
   };
 };
-luazip = buildLuaPackage rec {
+luazip = buildLuarocksPackage rec {
   pname = "luazip";
   version = "1.2.7-1";
 
@@ -764,7 +764,7 @@ luazip = buildLuaPackage rec {
     };
   };
 };
-luasec = buildLuaPackage rec {
+luasec = buildLuarocksPackage rec {
   pname = "luasec";
   version = "0.7alpha-2";
 
@@ -786,7 +786,7 @@ luasec = buildLuaPackage rec {
     };
   };
 };
-luasocket = buildLuaPackage rec {
+luasocket = buildLuarocksPackage rec {
   pname = "luasocket";
   version = "3.0rc1-2";
 
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 2ec453fd7306..3bce347453e0 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -73,32 +73,22 @@ let
   #     isLua51 isLua52 isLuaJIT buildLuaPackage lua;
   # });
 
+in
+with self; {
+
   # TODO add list of derivations
-  getLuaPaths = majorVersion: [
+  getLuaPath = majorVersion: [
      "lib/lua/${majorVersion}/?.lua" "share/lua/${majorVersion}/?.lua"
     "share/lua/${majorVersion}/?/init.lua" "lib/lua/${majorVersion}/?/init.lua"
   ];
-  getLuaCPaths = majorVersion: [
+  getLuaCPath = majorVersion: [
      "lib/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?.so" "share/lua/${majorVersion}/?/init.so"
   ];
 
 
-
-  # # makeSearchPath = subDir: packages:
-  # #   concatStringsSep ":" (map (path: path + "/" + subDir) (builtins.filter (x: x != null) packages));
-  # makeLuaPath =
-  # makeLuaCPath
-  # makeLuaPath = drvs: stdenv.lib.makeSearchPath python.sitePackages (requiredLuaModules drvs);
-  # makeLuaCPath = drvs: stdenv.lib.makeSearchPath python.sitePackages (requiredLuaModules drvs);
-
-  # inspired by makePythonPath
-  # makeLuaPath = :
-in
-with self; {
-
     inherit toLuaModule;
     inherit requiredLuaModules luaOlder luaAtLeast
-      isLua51 isLua52 isLuaJIT buildLuaPackage lua callPackage;
+      isLua51 isLua52 isLuaJIT buildLuarocksPackage buildLuaPackage lua callPackage;
 
   wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix {
     inherit lua; inherit (pkgs) makeSetupHook makeWrapper;
@@ -1142,4 +1132,5 @@ with self; {
   };
 
 });
+# TODO self ?
 in packages
