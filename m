From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Fri, 16 Mar 2018 02:48:15 +0000
Message-ID: <35636.c373587188@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373587188
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm thanks for your effort!

see this: https://github.com/kripken/emscripten-fastcomp/issues/224

> ... you should use the same emscripten version in all 3 repos (emcc should warn if you do not).

well, it didn't warn IIRC

> You must also use the same version of LLVM and clang (unrelated to emscripten - if those repos don't match, LLVM won't be able to use clang properly). The same emscripten version in those repos will take care of that for you. Likewise the same emscripten version will ensure you are on the right LLVM version.

i found that out the hard way. 

in general we should change nixpkgs expressions so that one defines the version number as `1.37.36` and all the 3 expressions download the same version. 

our roadmap should be:

* get emscriptenPackages to comiple with 1.37.36
    * emcc main.c -> produces something working
    * emconfigure seems to fail
* get a meaningful set of tests in the `emscripten` package working
* refactor the 3 expressions to use the same target version (only set once)

@everyone

i've been playing with 1.37.36 and implemented the unit testing:

* source: https://github.com/qknight/nixpkgs/tree/emscripten-1.37.16-to-1.37.36

* result : https://gist.github.com/qknight/fd7027a70830b4080e3b4352476e8009

altough there are lots of errors, this is not looking so bad. i'd love to select some meaningful tests and get these into nixpkgs. we can't do all, this requires at least 4220.752s to complete, which is too long!

# building emscriptenPackage.zlib

still this won't compile with the new toolchain. no clue why, anyone?

```
joachim@lenovo-t530 ~/D/p/n/nixpkgs> nix-env -f default.nix -I nixpkgs=. -iA emscriptenPackages.zlib
installing ‘emscripten-zlib-1.2.11’
these derivations will be built:
  /nix/store/8xlwzkd9lsziq188fyznsdmyqgmg7w5f-emscripten-zlib-1.2.11.drv
building path(s) ‘/nix/store/1az5xq03k6qjms3mdvaiix25fk51whv4-emscripten-zlib-1.2.11-static’, ‘/nix/store/ak7rqj9bdhdf0ll4idr6sb06jzrcb6s3-emscripten-zlib-1.2.11-dev’, ‘/nix/store/qi1k9vbp9jzavx44n96zv2ihz96c16af-emscripten-zlib-1.2.11’
unpacking sources
unpacking source archive /nix/store/rrzja19jbqxbfryp2zchb2ma5h041rxh-zlib-1.2.11.tar.gz
source root is zlib-1.2.11
setting SOURCE_DATE_EPOCH to timestamp 1484501380 of file zlib-1.2.11/zutil.c
patching sources
configuring
INFO:root:generating system asset: is_vanilla.txt... (this will be cached in "/tmp/nix-build-emscripten-zlib-1.2.11.drv-0/.emscripten_cache/is_vanilla.txt" for subsequent builds)
INFO:root: - ok
Compiler error reporting is too harsh for ./configure (perhaps remove -Werror).
** ./configure aborting.
ERROR:root:Configure step failed with non-zero return code 1! Command line: ['./configure', '--prefix=/nix/store/qi1k9vbp9jzavx44n96zv2ihz96c16af-emscripten-zlib-1.2.11'] at /tmp/nix-build-emscripten-zlib-1.2.11.drv-0/zlib-1.2.11
builder for ‘/nix/store/8xlwzkd9lsziq188fyznsdmyqgmg7w5f-emscripten-zlib-1.2.11.drv’ failed with exit code 1
error: build of ‘/nix/store/8xlwzkd9lsziq188fyznsdmyqgmg7w5f-emscripten-zlib-1.2.11.drv’ failed

```
