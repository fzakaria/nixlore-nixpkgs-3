From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] luarocks-nix: update
Date: Thu, 31 Jan 2019 06:40:33 +0000
Message-ID: <54978.patch.f6ec833a8c89@nixpkgs.nixlore.dev>
In-Reply-To: <54978@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978/commits/f6ec833a8c899cc3648fd7da60e4909dbe00e981
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-luarocks-packages  |  11 +-
 .../lua-modules/generated-packages.nix        | 951 ++++--------------
 pkgs/development/lua-modules/overrides.nix    |   6 +-
 .../tools/misc/luarocks/luarocks-nix.nix      |   4 +-
 4 files changed, 201 insertions(+), 771 deletions(-)

diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index cacff1464675..af125fc99efd 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -47,8 +47,7 @@ done
 
 # read returns a non-zero return code when it reaches EOF
 # so disable the checks just for the 2 read
-set +e
-read -d '' -r HEADER <<EOM
+HEADER="
 /* ${GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
 Regenerate it with:
 nixpkgs$ ${0} ${GENERATED_NIXFILE}
@@ -67,14 +66,12 @@ self
 self: super:
 with self;
 {
-EOM
+"
 
-read -d '' -r FOOTER <<'EOM'
+FOOTER="
 }
 /* GENERATED */
-EOM
-
-set -e
+"
 
 
 function convert_pkg () {
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 30c9ad53dea1..a46d504265bd 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1,31 +1,33 @@
+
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
+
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
@@ -36,84 +38,36 @@ ansicolors = buildLuarocksPackage rec {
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
-  pname = "basexx";
-  version = "0.4.0-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/basexx-0.4.0-1.src.rock;
-    sha256 = "1px8yrxg1qkk3kzdqj3siry742jdv4ysp2dmicxi15mkynqpjlzz";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/aiq/basexx";
-    description="A base2, base16, base32, base64 and base85 library for Lua";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-cqueues = buildLuarocksPackage rec {
-  pname = "cqueues";
-  version = "20171014.52-0";
-
-  src = fetchurl {
-    url    = https://luarocks.org/cqueues-20171014.52-0.src.rock;
-    sha256 = "0q3iy1ja20nq2sn2n6badzhjq5kni86pfc09n5g2c46q9ja3vfzx";
-  };
-  disabled = ( lua.luaversion != "5.2");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="make";
-
-  meta = {
-    homepage = "http://25thandclement.com/~william/projects/cqueues.html";
-    description="Continuation Queues: Embeddable asynchronous networking, threading, and notification framework for Lua on Unix.";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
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
@@ -124,106 +78,16 @@ dkjson = buildLuarocksPackage rec {
     };
   };
 };
-fifo = buildLuarocksPackage rec {
-  pname = "fifo";
-  version = "0.2-0";
-
-  src = fetchurl {
-    url    = https://luarocks.org/fifo-0.2-0.src.rock;
-    sha256 = "082c5g1m8brnsqj5gnjs65bm7z50l6b05cfwah14lqaqsr5a5pjk";
-  };
-
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/daurnimator/fifo.lua";
-    description="A lua library/'class' that implements a FIFO";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-lgi = buildLuarocksPackage rec {
-  pname = "lgi";
-  version = "0.9.2-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lgi-0.9.2-1.src.rock;
-    sha256 = "07ajc5pdavp785mdyy82n0w6d592n96g95cvq025d6i0bcm2cypa";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="make";
-
-  meta = {
-    homepage = "http://github.com/pavouk/lgi";
-    description="Lua bindings to GObject libraries";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-lpeg_patterns = buildLuarocksPackage rec {
-  pname = "lpeg_patterns";
-  version = "0.5-0";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lpeg_patterns-0.5-0.src.rock;
-    sha256 = "0mlw4nayrsdxrh98i26avz5i4170a9brciybw88kks496ra36v8f";
-  };
-
-
-  propagatedBuildInputs = [lua lpeg   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/daurnimator/lpeg_patterns/archive/v0.5.zip";
-    description="a collection of LPEG patterns";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-lpty = buildLuarocksPackage rec {
-  pname = "lpty";
-  version = "1.2.2-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lpty-1.2.2-1.src.rock;
-    sha256 = "1vxvsjgjfirl6ranz6k4q4y2dnxqh72bndbk400if22x8lqbkxzm";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="make";
-
-  meta = {
-    homepage = "http://www.tset.de/lpty/";
-    description="A simple facility for lua to control other programs via PTYs.";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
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
@@ -234,18 +98,16 @@ lrexlib-gnu = buildLuarocksPackage rec {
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
@@ -256,18 +118,16 @@ lrexlib-posix = buildLuarocksPackage rec {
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
@@ -278,62 +138,46 @@ ltermbox = buildLuarocksPackage rec {
     };
   };
 };
-lua-cjson = buildLuarocksPackage rec {
-  pname = "lua-cjson";
-  version = "2.1.0.6-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lua-cjson-2.1.0.6-1.src.rock;
-    sha256 = "0dqqkn0aygc780kiq2lbydb255r8is7raf7md0gxdjcagp8afps5";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://www.kyne.com.au/~mark/software/lua-cjson.php";
-    description="A fast JSON encoding/parsing module";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-lua-cmsgpack = buildLuarocksPackage rec {
+lua-cmsgpack = buildLuarocksPackage {
   pname = "lua-cmsgpack";
-  version = "0.3-2";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lua-cmsgpack-0.3-2.src.rock;
-    sha256 = "062nk6y99d24qhahwp9ss4q2xhrx40djpl4vgbpmjs8wv0ds84di";
-  };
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
+   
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
@@ -344,40 +188,22 @@ lua_cliargs = buildLuarocksPackage rec {
     };
   };
 };
-lua-iconv = buildLuarocksPackage rec {
-  pname = "lua-iconv";
-  version = "7-3";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lua-iconv-7-3.src.rock;
-    sha256 = "03xibhcqwihyjhxnzv367q4bfmzmffxl49lmjsq77g0prw8v0q83";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://ittner.github.com/lua-iconv/";
-    description="Lua binding to the iconv";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-lua-term = buildLuarocksPackage rec {
+lua-term = buildLuarocksPackage {
   pname = "lua-term";
-  version = "0.3-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lua-term-0.3-1.src.rock;
-    sha256 = "1bxfaskb30hpcaz8jmv5mshp56dgxlc2bm6fgf02z556cdy3kapm";
-  };
-
+  version = "0.7-1";
 
-  propagatedBuildInputs = [  ];
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/lua-term-0.7-1.rockspec;
+      sha256 = "0r9g5jw7pqr1dyj6w58dqlr7y7l0jp077n8nnji4phf10biyrvg2";
+   }).outPath;
 
+   src =  fetchurl {
+      url    = https://github.com/hoelzro/lua-term/archive/0.07.tar.gz;
+      sha256 = "0c3zc0cl3a5pbdn056vnlan16g0wimv0p9bq52h7w507f72x18f1";
+   };
+   
+  
+  
   buildType="builtin";
 
   meta = {
@@ -388,106 +214,16 @@ lua-term = buildLuarocksPackage rec {
     };
   };
 };
-lua-zlib = buildLuarocksPackage rec {
-  pname = "lua-zlib";
-  version = "1.2-0";
-
-  src = fetchurl {
-    url    = https://luarocks.org/lua-zlib-1.2-0.src.rock;
-    sha256 = "0qa0vnx45nxdj6fqag6fr627zsnd2bmrr9bdbm8jv6lcnyi6nhs2";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/brimworks/lua-zlib";
-    description="Simple streaming interface to zlib for Lua.";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-luacheck = buildLuarocksPackage rec {
-  pname = "luacheck";
-  version = "0.23.0-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luacheck-0.23.0-1.src.rock;
-    sha256 = "0akj61c7k1na2mggsckvfn9a3ljfp4agnmr9gp3mac4vin99a1cl";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua argparse luafilesystem   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/mpeterv/luacheck";
-    description="A static analyzer and a linter for Lua";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-luadbi = buildLuarocksPackage rec {
-  pname = "luadbi";
-  version = "0.6-2";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luadbi-0.6-2.src.rock;
-    sha256 = "1hil1h5yi44avjsvmhmvmgma2yl6yvkagxxvsvgpsdmp8jvn6gvj";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/mwild1/luadbi";
-    description="Database abstraction layer";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-luaexpat = buildLuarocksPackage rec {
-  pname = "luaexpat";
-  version = "1.3.0-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luaexpat-1.3.0-1.src.rock;
-    sha256 = "15jqz5q12i9zvjyagzwz2lrpzya64mih8v1hxwr0wl2gsjh86y5a";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://www.keplerproject.org/luaexpat/";
-    description="XML Expat parsing";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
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
@@ -498,172 +234,16 @@ luaffi = buildLuarocksPackage rec {
     };
   };
 };
-luaevent = buildLuarocksPackage rec {
-  pname = "luaevent";
-  version = "0.4.4-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luaevent-0.4.4-1.src.rock;
-    sha256 = "0yabg93m857mrnwyzxvpzx0jmlg8zdm0q1s3nmgrya1pmvzsz67g";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/harningt/luaevent";
-    description="libevent binding for Lua";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-luabitop = buildLuarocksPackage rec {
-  pname = "luabitop";
-  version = "1.0.1-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luabitop-1.0.1-1.src.rock;
-    sha256 = "18w7ibgrpws6k449x14rmlir9j39wizykwxd446a3cakphjcs55x";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="module";
-
-  meta = {
-    homepage = "http://bitop.luajit.org/";
-    description="Lua Bit Operations Module";
-    license = {
-      fullName = "MIT/X license";
-    };
-  };
-};
-luasocket = buildLuarocksPackage rec {
-  pname = "luasocket";
-  version = "3.0rc1-2";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luasocket-3.0rc1-2.src.rock;
-    sha256 = "1isin9m40ixpqng6ds47skwa4zxrc6w8blza8gmmq566w6hz50iq";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://luaforge.net/projects/luasocket/";
-    description="Network support for the Lua language";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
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
-  pname = "luafilesystem";
-  version = "1.7.0-2";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luafilesystem-1.7.0-2.src.rock;
-    sha256 = "0xhmd08zklsgpnpjr9rjipah35fbs8jd4v4va36xd8bpwlvx9rk5";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "git://github.com/keplerproject/luafilesystem";
-    description="File System Library for the Lua Programming Language";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-luaposix = buildLuarocksPackage rec {
-  pname = "luaposix";
-  version = "34.0.4-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luaposix-34.0.4-1.src.rock;
-    sha256 = "0yrm5cn2iyd0zjd4liyj27srphvy0gjrjx572swar6zqr4dwjqp2";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [bit32 lua std_normalize   ];
-
-  buildType="command";
-
-  meta = {
-    homepage = "http://github.com/luaposix/luaposix/";
-    description="Lua bindings for POSIX";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-luazip = buildLuarocksPackage rec {
-  pname = "luazip";
-  version = "1.2.7-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/luazip-1.2.7-1.src.rock;
-    sha256 = "1yprlr1ap6bhshhy88qfphmmyg9zp1py2hj2158iw6vsva0fk03l";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/mpeterv/luazip";
-    description="Library for reading files inside zip files";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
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
@@ -674,40 +254,22 @@ luuid = buildLuarocksPackage rec {
     };
   };
 };
-http = buildLuarocksPackage rec {
-  pname = "http";
-  version = "0.2-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/http-0.2-1.src.rock;
-    sha256 = "0i85rw2jq6rnqh3qjzvgjcix15spif3zza9z0x7rr2jcnsz999ir";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua compat53 bit32 cqueues luaossl basexx lpeg lpeg_patterns fifo   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://github.com/daurnimator/lua-http";
-    description="HTTP library for Lua";
-    license = {
-      fullName = "MIT";
-    };
-  };
-};
-penlight = buildLuarocksPackage rec {
+penlight = buildLuarocksPackage {
   pname = "penlight";
-  version = "1.3.1-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/penlight-1.3.1-1.src.rock;
-    sha256 = "10w7yf1n3nrr5ima9aggs9zd7mwiynb29df4vl2qb6ca0p2zrihk";
-  };
+  version = "1.5.4-1";
 
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/penlight-1.5.4-1.rockspec;
+      sha256 = "07mhsk9kmdxg4i2w4mrnnd2zs34bgggi9gigfplakxin96sa6c0p";
+   }).outPath;
 
-  propagatedBuildInputs = [luafilesystem   ];
-
+   src =  fetchurl {
+      url    = http://stevedonovan.github.io/files/penlight-1.5.4.zip;
+      sha256 = "138f921p6kdqkmf4pz115phhj0jsqf28g33avws80d2vq2ixqm8q";
+   };
+   
+  
+  propagatedBuildInputs = [luafilesystem  ];
   buildType="builtin";
 
   meta = {
@@ -718,152 +280,48 @@ penlight = buildLuarocksPackage rec {
     };
   };
 };
-say = buildLuarocksPackage rec {
+say = buildLuarocksPackage {
   pname = "say";
-  version = "1.2-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/say-1.2-1.src.rock;
-    sha256 = "0x367gyfzdv853ag2bbg5a2hsis4i9ryhb5brxp9gh136in5wjcw";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://olivinelabs.com/busted/";
-    description="Lua String Hashing/Indexing Library";
-    license = {
-      fullName = "MIT <http://opensource.org/licenses/MIT>";
-    };
-  };
-};
-std_normalize = buildLuarocksPackage rec {
-  pname = "std.normalize";
-  version = "2.0.2-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/std.normalize-2.0.2-1.src.rock;
-    sha256 = "0yn60zqnxflhhlv6xk6w0ifdfxk1qcg8gq1wnrrbwsxwpipsrfjh";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.4");
-
-  propagatedBuildInputs = [lua std__debug   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "https://lua-stdlib.github.io/normalize";
-    description="Normalized Lua Functions";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-std__debug = buildLuarocksPackage rec {
-  pname = "std._debug";
-  version = "1.0.1-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/std._debug-1.0.1-1.src.rock;
-    sha256 = "1qkcc5rph3ns9mzrfsa1671pb3hzbzfnaxvyw7zdly2b7ll88svz";
-  };
-  disabled = ( luaOlder "5.1") || ( luaAtLeast "5.5");
+  version = "1.3-1";
 
-  propagatedBuildInputs = [lua   ];
-
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://lua-stdlib.github.io/_debug";
-    description="Debug Hints Library";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
-inspect = buildLuarocksPackage {
-  pname = "inspect";
-  version = "3.1.1-0";
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/say-1.3-1.rockspec;
+      sha256 = "0bknglb0qwd6r703wp3hcb6z2xxd14kq4md3sg9al3b28fzxbhdv";
+   }).outPath;
 
    src =  fetchurl {
-    url    = https://luarocks.org/inspect-3.1.1-0.src.rock;
-    sha256 = "0k4g9ahql83l4r2bykfs6sacf9l1wdpisav2i0z55fyfcdv387za";
-  };
+      url    = https://github.com/Olivine-Labs/say/archive/v1.3-1.tar.gz;
+      sha256 = "1jh76mxq9dcmv7kps2spwcc6895jmj2sf04i4y9idaxlicvwvs13";
+   };
+   
   disabled = ( luaOlder "5.1");
-  propagatedBuildInputs = [lua   ];
-
+  propagatedBuildInputs = [lua  ];
   buildType="builtin";
 
   meta = {
-    homepage = "https://github.com/kikito/inspect.lua";
-    description="Lua table visualizer, ideal for debugging";
+    homepage = "http://olivinelabs.com/busted/";
+    description="Lua String Hashing/Indexing Library";
     license = {
       fullName = "MIT <http://opensource.org/licenses/MIT>";
     };
   };
 };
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
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/luv-1.22.0-1.rockspec;
+      sha256 = "0yxjy9wj4aqbv1my8fkciy2xar5si6bcsszipgyls24rl6lnmga3";
+   }).outPath;
 
+   src =  fetchurl {
+      url    = https://github.com/luvit/luv/releases/download/1.22.0-1/luv-1.22.0-1.tar.gz;
+      sha256 = "1xvz4a0r6kd1xqxwm55g9n6imprxb79600x7dhyillrz7p5nm217";
+   };
+   
   disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua pkgs.libuv ];
-
-  NIX_DEBUG=8;
+  propagatedBuildInputs = [lua  ];
   buildType="cmake";
 
   meta = {
@@ -874,21 +332,16 @@ luv = buildLuarocksPackage {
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
@@ -899,18 +352,16 @@ luasystem = buildLuarocksPackage rec {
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
@@ -921,18 +372,16 @@ mediator_lua = buildLuarocksPackage rec {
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
-
-  propagatedBuildInputs = [  ];
-
+  src =  fetchurl {
+      url    = http://luarocks.org/manifests/teto/mpack-1.0.7-0.src.rock;
+      sha256 = "0nq4ixaminkc7fwfpivysyv0al3j5dffsvgdrnwnqdg3w7jgfbw7";
+   };
+  
+  
   buildType="builtin";
 
   meta = {
@@ -943,18 +392,16 @@ mpack = buildLuarocksPackage rec {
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
@@ -965,18 +412,22 @@ nvim-client = buildLuarocksPackage rec {
     };
   };
 };
-busted = buildLuarocksPackage rec {
+busted = buildLuarocksPackage {
   pname = "busted";
-  version = "2.0.rc12-1";
-
-  src = fetchurl {
-    url    = http://luarocks.org/manifests/teto/busted-2.0.rc12-1.src.rock;
-    sha256 = "18fzdc7ww4nxwinnw9ah5hi329ghrf0h8xrwcy26lk9qcs9n079z";
-  };
-  disabled = ( luaOlder "5.1");
+  version = "2.0.rc13-0";
 
-  propagatedBuildInputs = [lua lua_cliargs luafilesystem luasystem dkjson say luassert lua-term penlight mediator_lua   ];
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/busted-2.0.rc13-0.rockspec;
+      sha256 = "0hrvhg1324q5ra6cpjh1y3by6lrzs0ljah4jl48l8xlgw1z9z1q5";
+   }).outPath;
 
+   src =  fetchurl {
+      url    = https://github.com/Olivine-Labs/busted/archive/v2.0.rc13-0.tar.gz;
+      sha256 = "0m72bldn1r6j94ahcfmpaq1mmysrshf9qi9fjas7hpal0jp8ivvl";
+   };
+   
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua lua_cliargs luafilesystem luasystem dkjson say luassert lua-term penlight mediator_lua  ];
   buildType="builtin";
 
   meta = {
@@ -987,18 +438,22 @@ busted = buildLuarocksPackage rec {
     };
   };
 };
-luassert = buildLuarocksPackage rec {
+luassert = buildLuarocksPackage {
   pname = "luassert";
-  version = "1.7.10-0";
-
-  src = fetchurl {
-    url    = http://luarocks.org/manifests/teto/luassert-1.7.10-0.src.rock;
-    sha256 = "03kd0zhpl2ir0r45z12bayvwahy8pbbcwk1vfphf0zx11ik84rss";
-  };
-  disabled = ( luaOlder "5.1");
+  version = "1.7.11-0";
 
-  propagatedBuildInputs = [lua say   ];
+  knownRockspec = ( fetchurl {
+      url    = https://luarocks.org/luassert-1.7.11-0.rockspec;
+      sha256 = "12zgybcv8acjzvjdbxd1764s1vxbksxdv9fkvsymcsdmppxkbd0s";
+   }).outPath;
 
+   src =  fetchurl {
+      url    = https://github.com/Olivine-Labs/luassert/archive/v1.7.11.tar.gz;
+      sha256 = "1vwq3wqj9cjyz9lnf1n38yhpcglr2h40v3n9096i8vcpmyvdb3ka";
+   };
+   
+  disabled = ( luaOlder "5.1");
+  propagatedBuildInputs = [lua say  ];
   buildType="builtin";
 
   meta = {
@@ -1009,18 +464,16 @@ luassert = buildLuarocksPackage rec {
     };
   };
 };
-coxpcall = buildLuarocksPackage rec {
+coxpcall = buildLuarocksPackage {
   pname = "coxpcall";
   version = "1.17.0-1";
 
-  src = fetchurl {
-    url    = https://luarocks.org/manifests/hisham/coxpcall-1.17.0-1.src.rock;
-    sha256 = "0n1jmda4g7x06458596bamhzhcsly6x0p31yp6q3jz4j11zv1zhi";
-  };
-
-
-  propagatedBuildInputs = [  ];
-
+  src =  fetchurl {
+      url    = https://luarocks.org/manifests/hisham/coxpcall-1.17.0-1.src.rock;
+      sha256 = "0n1jmda4g7x06458596bamhzhcsly6x0p31yp6q3jz4j11zv1zhi";
+   };
+  
+  
   buildType="builtin";
 
   meta = {
@@ -1031,27 +484,7 @@ coxpcall = buildLuarocksPackage rec {
     };
   };
 };
-lpeg = buildLuarocksPackage rec {
-  pname = "lpeg";
-  version = "1.0.1-1";
-
-  src = fetchurl {
-    url    = https://luarocks.org/manifests/gvvaughan/lpeg-1.0.1-1.src.rock;
-    sha256 = "17ganb7sd4cd6l1zy00dr9717pcqngcn8wpafx7nki2m04gf76ql";
-  };
-  disabled = ( luaOlder "5.1");
-
-  propagatedBuildInputs = [lua   ];
 
-  buildType="builtin";
-
-  meta = {
-    homepage = "http://www.inf.puc-rio.br/~roberto/lpeg.html";
-    description="Parsing Expression Grammars For Lua";
-    license = {
-      fullName = "MIT/X11";
-    };
-  };
-};
 }
 /* GENERATED */
+
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 6f2d4239c607..0f8e26199aa2 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -42,12 +42,12 @@ with super;
     disabled = !isLua51;
   });
   luaexpat = super.luaexpat.override({
-    buildInputs = [ expat.dev ];
+    buildInputs = [ pkgs.expat.dev ];
     disabled = isLuaJIT;
   });
   luaevent = super.luaevent.override({
     buildInputs = with pkgs; [ libevent.dev libevent ];
-    extraConfig=''
+    extraConfig = with pkgs; ''
       variables={
         EVENT_INCDIR="${libevent.dev}/include";
         EVENT_LIBDIR="${libevent}/lib";
@@ -66,7 +66,7 @@ with super;
   });
   cjson = lua-cjson;
   luadbi = super.luadbi.override({
-    buildInputs = [ mysql.connector-c postgresql sqlite ];
+    buildInputs = with pkgs; [ mysql.connector-c postgresql sqlite ];
   });
   luasec = super.luasec.override({
     extraConfig = with pkgs; ''
diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
index 3728caf193ae..a918cb0c6475 100644
--- a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
+++ b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
@@ -3,7 +3,7 @@ luarocks.overrideAttrs(old: {
   src = fetchFromGitHub {
     owner = "teto";
     repo = "luarocks";
-    rev = "d669e8e118e6ca8bff05f32dbc9e5589e6ac45d2";
-    sha256 = "1lay3905a5sx2a4y68lbys0913qs210hcj9kn2lbqinw86c1vyc3";
+    rev = "f9dc7892214bff6bce822d94aca3331048e61df0";
+    sha256 = "117qqbiv87p2qw0zwapl7b0p4wgnn9f8k0qpppkj3653a1bwli05";
   };
 })
