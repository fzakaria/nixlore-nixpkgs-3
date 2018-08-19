From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd and libndypes: init at 0.2.0dev3
Date: Sun, 19 Aug 2018 10:22:00 +0000
Message-ID: <44914.c414117890@nixpkgs.nixlore.dev>
In-Reply-To: <44914@nixpkgs.nixlore.dev>
References: <44914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44914#issuecomment-414117890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44914&attempt_id=eae30a02-6d3e-4a95-a634-ee0c17df45fd)

Attempted: libxnd

Partial log (click to expand)
```
clang -I.. -Wall -Wextra -std=c11 -pedantic -O2 -g -fPIC -c util.c -o .objs/util.o
clang -I.. -Wall -Wextra -std=c11 -pedantic -O2 -g -fPIC -c values.c -o .objs/values.o
ld '-shared' -o libndtypes.0.2.0dev3.dylib .objs/alloc.o .objs/attr.o .objs/context.o .objs/copy.o .objs/encodings.o .objs/equal.o .objs/grammar.o .objs/io.o .objs/lexer.o .objs/match.o .objs/ndtypes.o .objs/parsefuncs.o .objs/parser.o .objs/seq.o .objs/symtable.o .objs/util.o .objs/values.o compat/.objs/bpgrammar.o compat/.objs/bplexer.o compat/.objs/import.o
ld: unknown option: -shared
make[1]: *** [Makefile:57: libndtypes.0.2.0dev3.dylib] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libndtypes-0.2.0dev3.drv-0/source/libndtypes'
make: *** [Makefile:23: default] Error 2
builder for '/nix/store/c5jjw9gsdrs3kcskq7lkzpxq2y7c2qhn-libndtypes-0.2.0dev3.drv' failed with exit code 2
cannot build derivation '/nix/store/6jm4cwzx4v91n9iwbm7674mrinxif8mw-libxnd-0.2.0dev3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6jm4cwzx4v91n9iwbm7674mrinxif8mw-libxnd-0.2.0dev3.drv' failed
```
