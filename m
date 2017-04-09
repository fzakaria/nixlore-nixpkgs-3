From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak: adding Darwin support
Date: Sun, 09 Apr 2017 06:52:58 +0000
Message-ID: <24163.c292768126@nixpkgs.nixlore.dev>
In-Reply-To: <24163@nixpkgs.nixlore.dev>
References: <24163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24163#issuecomment-292768126
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this on my system:

```
ranlib Darwin_OPT.OBJ/libjs.a
ranlib: file: Darwin_OPT.OBJ/libjs.a(jslong.o) has no symbols
cc -dynamiclib  -framework System -o Darwin_OPT.OBJ/libjs.dylib Darwin_OPT.OBJ/jsapi.o Darwin_OPT.OBJ/jsarena.o Darwin_OPT.OBJ/jsarray.o Darwin_OPT.OBJ/jsatom.o Darwin_OPT.OBJ/jsbool.o Darwin_OPT.OBJ/jscntxt.o Darwin_OPT.OBJ/jsdate.o Darwin_OPT.OBJ/jsdbgapi.o Darwin_OPT.OBJ/jsdhash.o Darwin_OPT.OBJ/jsdtoa.o Darwin_OPT.OBJ/jsemit.o Darwin_OPT.OBJ/jsexn.o Darwin_OPT.OBJ/jsfun.o Darwin_OPT.OBJ/jsgc.o Darwin_OPT.OBJ/jshash.o Darwin_OPT.OBJ/jsinterp.o Darwin_OPT.OBJ/jsinvoke.o Darwin_OPT.OBJ/jsiter.o Darwin_OPT.OBJ/jslock.o Darwin_OPT.OBJ/jslog2.o Darwin_OPT.OBJ/jslong.o Darwin_OPT.OBJ/jsmath.o Darwin_OPT.OBJ/jsnum.o Darwin_OPT.OBJ/jsobj.o Darwin_OPT.OBJ/jsopcode.o Darwin_OPT.OBJ/jsparse.o Darwin_OPT.OBJ/jsprf.o Darwin_OPT.OBJ/jsregexp.o Darwin_OPT.OBJ/jsscan.o Darwin_OPT.OBJ/jsscope.o Darwin_OPT.OBJ/jsscript.o Darwin_OPT.OBJ/jsstr.o Darwin_OPT.OBJ/jsutil.o Darwin_OPT.OBJ/jsxdrapi.o Darwin_OPT.OBJ/jsxml.o Darwin_OPT.OBJ/prmjtime.o   -L/private/tmp/nix-build-riak-2.2.0.drv-0/riak-2.2.0/deps/erlang_js/c_src/system/lib -lnspr4
ld: framework not found System
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [rules.mk:125: Darwin_OPT.OBJ/libjs.dylib] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-riak-2.2.0.drv-0/riak-2.2.0/deps/erlang_js/c_src/js/src'
make[3]: *** [rules.mk:66: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-riak-2.2.0.drv-0/riak-2.2.0/deps/erlang_js/c_src/js/src'
make[2]: *** [Makefile:30: /private/tmp/nix-build-riak-2.2.0.drv-0/riak-2.2.0/deps/erlang_js/c_src/system/lib/libjs.a] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-riak-2.2.0.drv-0/riak-2.2.0/deps/erlang_js/c_src'
make[1]: *** [GNUmakefile:17: c_src] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-riak-2.2.0.drv-0/riak-2.2.0/deps/erlang_js'
ERROR: Command [compile] failed!
```
