From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Adding sphinx as build dependency to build man pages
Date: Sun, 25 Nov 2018 22:16:09 +0000
Message-ID: <50920.c441478643@nixpkgs.nixlore.dev>
In-Reply-To: <50920@nixpkgs.nixlore.dev>
References: <50920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50920#issuecomment-441478643
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks build for me? But haven't investigated beyond local tree.  Quick look at hydra suggests it's not a general problem but just mentioning in case anyone else encounters this.

In case this helps or anyone's curious:

```
making output directory...
building [mo]: targets for 0 po files that are out of date
building [html]: targets for 4 source files that are out of date
updating environment: 4 added, 0 changed, 0 removed
reading sources... [ 25%] index
reading sources... [ 50%] intro
reading sources... [ 75%] invoking
reading sources... [100%] markup

looking for now-outdated files... none found
pickling environment... done
checking consistency... done
preparing documents... done
writing output... [ 25%] index

Extension error:
The 'ghc-flag' directive is already registered to domain std

Extension error:
The 'ghc-flag' directive is already registered to domain std
writing output... [ 50%] intro
writing output... [ 75%] invoking
make[1]: *** [docs/users_guide/ghc.mk:16: docs/users_guide/build-html/users_guide/index.html] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [docs/users_guide/ghc.mk:28: docs/users_guide/build-man/ghc.1] Error 2
writing output... [100%] markup

/build/ghc-8.4.4/utils/haddock/doc/invoking.rst:457: WARNING: unknown option: -cpp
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
builder for '/nix/store/h07kn8nz18jjkbdjv9vj7pyxp2n7zrbm-ghc-8.4.4.drv' failed with exit code 2
```

Don't know if it matters but using sphinx 1.8.1/1.8.2, as opposed to the 1.7.9 on master-- but no reason to believe that's related :).
