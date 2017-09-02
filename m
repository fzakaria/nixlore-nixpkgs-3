From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten toolchain
Date: Sat, 02 Sep 2017 10:17:11 +0000
Message-ID: <16208.c326735411@nixpkgs.nixlore.dev>
In-Reply-To: <16208@nixpkgs.nixlore.dev>
References: <16208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16208#issuecomment-326735411
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be some documentation on this emscripten packages and whether there are any package hooks to using emscripten to be concerned about. My experiments with this shows that when using something like `emscriptenPackages.zlib`, the results is that these directories gets produced:

```
nix/store/*-emscripten-zlib-*/
nix/store/*-emscripten-zlib-*-dev/
nix/store/*-emscripten-zlib-*-static/
```

As usual with emscripten, there are no shared objects, hence there is nothing in `nix/store/*-emscripten-zlib-*/lib`, even though this is added to the `$NIX_LDFLAGS`.

However there is a static library: `nix/store/*-emscripten-zlib-*-static/lib/libz.a`, furthermore this static archive is in fact llvm bitcode, and according to emscripten docs, this would be better nameed `libz.bc` not `libz.a` to avoid confusion.

The pkg-config supplied in `nix/store/*-emscripten-zlib-*-dev/lib/pkgconfig/zlib.pc` only shows this:

```
prefix=/nix/store/jv3ba7jvc43xdlgxl6120r8kny4c7p9q-emscripten-zlib-1.2.11
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
sharedlibdir=${libdir}
includedir=/nix/store/638qx68yv08zx7212d14wxm4myzlvwns-emscripten-zlib-1.2.11-dev/include

Name: zlib
Description: zlib compression library
Version: 1.2.11

Requires:
Libs: -L${libdir} -L${sharedlibdir} -lz
Cflags: -I${includedir}
```

Which doesn't mention the static directory at all, which I think means that uses of package config won't result in finding the necessary static library.

Overall I'm still not entirely sure how you're meant to build an emscripten package that relies on nixpkgs emscriptenPackages.zlib instead of using the zlib port (which does a remote download, which is bad). I suppose one could use the `${emscriptenPackages.zlib.static}` to get the static directory, but shouldn't this be encoded into a package hook specific to emscripten builds? What if the package already has a configure script that looks for system provided zlib?

Further reading has led me to this: https://github.com/kripken/emscripten/pull/2486 Basically any generated package config files when using buildEmscriptenPackage/emscriptenStdenv should follow those standards.
