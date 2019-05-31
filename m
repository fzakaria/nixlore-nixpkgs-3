From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Fri, 31 May 2019 19:21:25 +0000
Message-ID: <29661.c497831078@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497831078
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three interesting stuffs:
I reproduce the error/warning (without a crash on segfault) in cling doing simply:
```
[cling]$ #include <cstdio>
In file included from input_line_3:1:
In file included from /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/include/c++/7.3.0/cstdio:41:
In file included from /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu/bits/c++config.h:533:
/nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu/bits/os_defines.h:39:10: fatal error: 'features.h' file not found
#include <features.h>
         ^~~~~~~~~~~~

```
Searching about the two error messages below made me find on git-hub this opened issue: https://github.com/tweag/jupyterWith/issues/24 opened by @MMesch

I think it is totally related.
```
$ ./result/bin/cling -print-libgcc-file-name
libgcc.a
No Command jobs were built.
Could not get cc1 arguments.
Compiler instance could not be created.
Could not create Interpreter instance: No such file or directory
```
```
$ ./result/bin/cling -print-search-dirs
programs: =./result/bin:/..//bin
libraries: =/nix/store/m8rhb53x4n97x73wg3kks0i01i1c570s-cling/bin/../lib/clang/5.0.0:./result/bin/../lib
No Command jobs were built.
Could not get cc1 arguments.
Compiler instance could not be created.
Could not create Interpreter instance: Illegal seek
```
