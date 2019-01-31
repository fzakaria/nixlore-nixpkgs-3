From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] removed packages already available in nixpkgs
Date: Thu, 31 Jan 2019 06:40:34 +0000
Message-ID: <54978.patch.8cd85ffece9a@nixpkgs.nixlore.dev>
In-Reply-To: <54978@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978/commits/8cd85ffece9a109d7fece0be1fd8b572af6c49c4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv  | 23 -------
 pkgs/development/lua-modules/overrides.nix | 72 ----------------------
 2 files changed, 95 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 8ea7176fc799..e7c42925c5b2 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -1,38 +1,16 @@
 ansicolors,
 argparse,
-basexx,
-cqueues
 dkjson
-fifo
-lgi
-lpeg_patterns
-lpty,
 lrexlib-gnu,
 lrexlib-posix,
 ltermbox,
-lua-cjson,
 lua-cmsgpack,
 lua_cliargs,
-lua-iconv,
 lua-term,
-lua-zlib,
-luacheck,
-luadbi,
-luaexpat,
 luaffi,http://luarocks.org/dev,
-luaevent,
-luabitop,
-luasocket,
-luafilesystem,
-luaposix,
-luasec,
-luazip,
 luuid,
-http,
 penlight,
 say,
-std.normalize,
-std._debug,
 luv,
 luasystem,
 mediator_lua,http://luarocks.org/manifests/teto
@@ -41,4 +19,3 @@ nvim-client,http://luarocks.org/manifests/teto
 busted,http://luarocks.org/manifests/teto
 luassert,http://luarocks.org/manifests/teto
 coxpcall,https://luarocks.org/manifests/hisham,1.17.0-1
-lpeg,https://luarocks.org/manifests/gvvaughan
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0f8e26199aa2..20a24681b6ae 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -6,89 +6,21 @@ with super;
   #### manual fixes for generated packages
   ##########################################3
 
-  lgi = super.lgi.overrideAttrs(oa: {
-    nativeBuildInputs = [ pkgs.pkgconfig ];
-    buildInputs = with pkgs; oa.buildInputs ++  [ glib gobjectIntrospection];
-    patches = [
-        (pkgs.fetchpatch {
-            name = "lgi-find-cairo-through-typelib.patch";
-            url = "https://github.com/psychon/lgi/commit/46a163d9925e7877faf8a4f73996a20d7cf9202a.patch";
-            sha256 = "0gfvvbri9kyzhvq3bvdbj2l6mwvlz040dk4mrd5m9gz79f7w109c";
-        })
-    ];
-  });
-
   ltermbox = super.ltermbox.override( {
     disabled = !isLua51 || isLuaJIT;
   });
 
-  luazip = super.luazip.overrideAttrs(old: {
-    buildInputs = old.buildInputs ++ [ pkgs.zziplib ];
-  });
-
   lua-cmsgpack = super.lua-cmsgpack.override({
     # TODO this should work with luajit once we fix luajit headers ?
     disabled = (!isLua51) || isLuaJIT;
   });
 
-  luazlib = lua-zlib;
-  lua-zlib = super.lua-zlib.override({
-    buildInputs = [ pkgs.zlib.dev ];
-    disabled = luaOlder "5.1" || luaAtLeast "5.4";
-  });
-
-  lua-iconv = super.lua-iconv.override({
-    buildInputs = [ pkgs.libiconv ];
-    disabled = !isLua51;
-  });
-  luaexpat = super.luaexpat.override({
-    buildInputs = [ pkgs.expat.dev ];
-    disabled = isLuaJIT;
-  });
-  luaevent = super.luaevent.override({
-    buildInputs = with pkgs; [ libevent.dev libevent ];
-    extraConfig = with pkgs; ''
-      variables={
-        EVENT_INCDIR="${libevent.dev}/include";
-        EVENT_LIBDIR="${libevent}/lib";
-      }
-      '';
-    disabled = luaOlder "5.1" || luaAtLeast "5.4" || isLuaJIT;
-  });
   lrexlib-posix = super.lrexlib-posix.override({
     buildInputs = [ pkgs.glibc.dev ];
   });
   lrexlib-gnu = super.lrexlib-gnu.override({
     buildInputs = [ pkgs.gnulib ];
   });
-  lua-cjson = super.lua-cjson.override({
-    disabled = isLuaJIT;
-  });
-  cjson = lua-cjson;
-  luadbi = super.luadbi.override({
-    buildInputs = with pkgs; [ mysql.connector-c postgresql sqlite ];
-  });
-  luasec = super.luasec.override({
-    extraConfig = with pkgs; ''
-      variables={
-        OPENSSL_INCDIR="${openssl.dev}/include";
-        OPENSSL_LIBDIR="${openssl.out}/lib";
-      }
-      '';
-  });
-  cqueues = super.cqueues.override({
-    nativeBuildInputs = [ pkgs.gnum4 ];
-    buildInputs = [ pkgs.openssl ];
-    extraConfig = with pkgs; ''
-      variables={
-        CRYPTO_INCDIR="${openssl.dev}/include";
-        CRYPTO_LIBDIR="${openssl.out}/lib";
-        OPENSSL_INCDIR="${openssl.dev}/include";
-        OPENSSL_LIBDIR="${openssl.out}/lib";
-      }
-      '';
-  });
-
   luv = super.luv.overrideAttrs(oa: {
     propagatedBuildInputs = oa.propagatedBuildInputs ++ [ pkgs.libuv ];
   });
@@ -98,8 +30,4 @@ with super;
       install -D completions/zsh/_busted $out/share/zsh/site-functions/_busted
     '';
   });
-
-  # for backwards compatibility
-  std._debug = super.std__debug;
-  std._normalize = super.std__normalize;
  }
