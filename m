From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.10.0 -> 1.11.0, dmd: 2.081.1 -> 2.081.2, dtools: 2.081.1 -> 2.081.2
Date: Mon, 20 Aug 2018 11:33:36 +0000
Message-ID: <45355.c414285384@nixpkgs.nixlore.dev>
In-Reply-To: <45355@nixpkgs.nixlore.dev>
References: <45355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45355#issuecomment-414285384
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing this I noticed that Literate is broken that was submitted by @RocketPuppy:
```
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p Literate -p dmd -p dtools -p dub -p gtkd -p ldc -p tilix
these derivations will be built:
  /nix/store/x2i0rsa60hy3199c91jy7j0yd6hy6ckv-Literate-2017-05-28.drv
building '/nix/store/x2i0rsa60hy3199c91jy7j0yd6hy6ckv-Literate-2017-05-28.drv'...
unpacking sources
unpacking source archive /nix/store/nmh124f6x0b5hgs6z66s42x9jmvyhd50-Literate-23928d6
source root is Literate-23928d6
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash
dub --root=lit/tangle build
Performing "debug" build using dmd for x86_64.
tangle ~master: building configuration "application"...
lit/tangle/src/parser.d(212,14): Deprecation: package `std.regex` is not accessible here, perhaps add `static import std.regex;`
lit/tangle/src/util.d(48,25): Deprecation: `parser.matchAll` is not visible from module `util`
lit/tangle/src/util.d(48,45): Deprecation: `parser.regex` is not visible from module `util`
lit/tangle/src/util.d(48,68): Deprecation: `parser.matchAll` is not visible from module `util`
lit/tangle/src/util.d(48,88): Deprecation: `parser.regex` is not visible from module `util`
lit/tangle/src/util.d(50,29): Deprecation: `parser.matchAll` is not visible from module `util`
lit/tangle/src/util.d(50,49): Deprecation: `parser.regex` is not visible from module `util`
lit/tangle/src/util.d(54,41): Deprecation: `parser.canFind` is not visible from module `util`
lit/tangle/src/util.d(54,89): Deprecation: `parser.canFind` is not visible from module `util`
lit/tangle/src/util.d(69,24): Deprecation: `parser.canFind` is not visible from module `util`
lit/tangle/src/util.d(77,31): Deprecation: `parser.canFind` is not visible from module `util`
Linking...
bin/tangle -odir source lit/*.lit
dub build --build=release
Package dmarkdown not found in registry at https://code.dlang.org/ (fallback ["registry at http://code.dlang.org/", "registry at https://code-mirror.dlang.io/", "registry at https://code-mirr
or2.dlang.io/", "registry at https://dub-registry.herokuapp.com/"]): Couldn't resolve host name on handle D72200
Performing "release" build using dmd for x86_64.
dmarkdown ~master: building configuration "library"...
lit/markdown/source/dmarkdown/markdown.d(820,10): Deprecation: module `std.ascii` is not accessible here, perhaps add `static import std.ascii;`
literate ~master: building configuration "application"...
source/globals.d(19,1): Error: Implicit string concatenation is deprecated, use "Lit: Literate Programming System\x0a" ~ "\x0a" instead
source/globals.d(20,1): Error: Implicit string concatenation is deprecated, use "\x0a" ~ "Usage: lit [options] <inputs>\x0a" instead
source/globals.d(21,1): Error: Implicit string concatenation is deprecated, use "Usage: lit [options] <inputs>\x0a" ~ "\x0a" instead
source/globals.d(22,1): Error: Implicit string concatenation is deprecated, use "\x0a" ~ "Options:\x0a" instead
source/globals.d(23,1): Error: Implicit string concatenation is deprecated, use "Options:\x0a" ~ "--help       -h         Show this help text\x0a" instead
source/globals.d(24,1): Error: Implicit string concatenation is deprecated, use "--help       -h         Show this help text\x0a" ~ "--tangle     -t         Only compile code files\x0a" inste
ad
source/globals.d(25,1): Error: Implicit string concatenation is deprecated, use "--tangle     -t         Only compile code files\x0a" ~ "--weave      -w         Only compile HTML files\x0a" i
nstead
source/globals.d(26,1): Error: Implicit string concatenation is deprecated, use "--weave      -w         Only compile HTML files\x0a" ~ "--no-output  -no        Do not generate any output fil
es\x0a" instead
source/globals.d(27,1): Error: Implicit string concatenation is deprecated, use "--no-output  -no        Do not generate any output files\x0a" ~ "--out-dir    -odir DIR  Put the generated fil
es in DIR\x0a" instead
source/globals.d(28,1): Error: Implicit string concatenation is deprecated, use "--out-dir    -odir DIR  Put the generated files in DIR\x0a" ~ "--compiler   -c         Report compiler errors
(needs @compiler to be defined)\x0a" instead
source/globals.d(29,1): Error: Implicit string concatenation is deprecated, use "--compiler   -c         Report compiler errors (needs @compiler to be defined)\x0a" ~ "--linenums   -l    STR
 Write line numbers prepended with STR to the output file\x0a" instead
source/globals.d(30,1): Error: Implicit string concatenation is deprecated, use "--linenums   -l    STR  Write line numbers prepended with STR to the output file\x0a" ~ "--md-compiler COMPILE
R  Use COMPILER as the markdown compiler instead of the built-in one\x0a" instead
source/globals.d(31,1): Error: Implicit string concatenation is deprecated, use "--md-compiler COMPILER  Use COMPILER as the markdown compiler instead of the built-in one\x0a" ~ "--version
 -v         Show the version number and compiler information" instead
source/weaver.d(299,18): Error: Implicit string concatenation is deprecated, use "<!DOCTYPE html>\x0a" ~ "<html>\x0a" instead
source/weaver.d(300,18): Error: Implicit string concatenation is deprecated, use "<html>\x0a" ~ "<head>\x0a" instead
source/weaver.d(301,18): Error: Implicit string concatenation is deprecated, use "<head>\x0a" ~ "<meta charset=\"utf-8\">\x0a" instead
source/weaver.d(302,18): Error: Implicit string concatenation is deprecated, use "<meta charset=\"utf-8\">\x0a" ~ "<title>" instead
source/weaver.d(307,18): Error: Implicit string concatenation is deprecated, use "</style>\x0a" ~ "</head>\x0a" instead
source/weaver.d(311,15): Error: Implicit string concatenation is deprecated, use "<body onload=\"prettyPrint()\">\x0a" ~ "<section>\x0a" instead
dmd failed with exit code 1.
make: *** [Makefile:3: release] Error 2
builder for '/nix/store/x2i0rsa60hy3199c91jy7j0yd6hy6ckv-Literate-2017-05-28.drv' failed with exit code 2
```
