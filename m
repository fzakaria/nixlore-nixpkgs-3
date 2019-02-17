From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Sun, 17 Feb 2019 18:03:52 +0000
Message-ID: <53748.c464488717@nixpkgs.nixlore.dev>
In-Reply-To: <53748@nixpkgs.nixlore.dev>
References: <53748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53748#issuecomment-464488717
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to verify if cereal/psqueues are still a problem but I'm getting the build failure below. I found a similar problem here: https://github.com/NixOS/nixpkgs/pull/50920#issuecomment-441478643
```
building [html]: targets for 4 source files that are out of date
updating environment: 4 added, 0 changed, 0 removed
reading sources... [ 25%] index
reading sources... [ 50%] intro
reading sources... [ 75%] invoking

Extension error:
The 'ghc-flag' directive is already registered to domain std
reading sources... [100%] markup
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
make[1]: *** [docs/users_guide/ghc.mk:16: docs/users_guide/build-html/users_guide/index.html] Error 2
make[1]: *** Waiting for unfinished jobs....
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]

Extension error:
The 'ghc-flag' directive is already registered to domain std

looking for now-outdated files... none found
pickling environment... done
checking consistency... done
preparing documents... done
writing output... [ 25%] index
make[1]: *** [docs/users_guide/ghc.mk:28: docs/users_guide/build-man/ghc.1] Error 2
writing output... [ 50%] intro
writing output... [ 75%] invoking
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
<<ghc: 20003168 bytes, 11 GCs, 233684/298496 avg/max bytes residency (2 samples), 24M in use, 0.000 INIT (0.004 elapsed), 0.021 MUT (0.876 elapsed), 0.019 GC (0.028 elapsed) :ghc>>
writing output... [100%] markup

/private/tmp/501/nix-build-ghc-8.4.4.drv-0/ghc-8.4.4/utils/haddock/doc/invoking.rst:457: WARNING: unknown option: -cpp
generating indices... genindex
writing additional pages... search
copying static files... done
copying extra files... done
dumping search index in English (code: en) ... done
dumping object inventory... done
build succeeded, 1 warning.

The HTML pages are in .build-html.
cp -R utils/haddock/doc/.build-html utils/haddock/doc/haddock
make: *** [Makefile:127: all] Error 2
builder for '/nix/store/h7zflbah2x7n9zqcpfif3x3wzb12hqj2-ghc-8.4.4.drv' failed with exit code 2
cannot build derivation '/nix/store/fd4jy5xjyjaj02wv3y8g8bwvabbhd95k-purescript-0.12.2.drv': 1 dependencies couldn't be built

```
