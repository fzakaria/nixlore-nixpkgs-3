From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Mon, 18 Feb 2019 00:22:33 +0000
Message-ID: <53748.c464533216@nixpkgs.nixlore.dev>
In-Reply-To: <53748@nixpkgs.nixlore.dev>
References: <53748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53748#issuecomment-464533216
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A sequential build failed as well. Still waiting for the job to finish, but I suspect it's due to the latest sphinx update.

```
cat utils/runghc/runghc.wrapper                                     >> inplace/bin/runghc
chmod +x                                                     inplace/bin/runghc
/nix/store/7p3m7ahh8p5wib5s8f1hfl7jxixqra2w-python3.7-sphinx-1.8.3/bin/sphinx-build -b html -d docs/users_guide/.doctrees-html -D latex_paper_size=letter docs/users_guide docs/users_guide/build-html/users_guide
Running Sphinx v1.8.3

Extension error:
The 'ghc-flag' directive is already registered to domain std
make[1]: *** [docs/users_guide/ghc.mk:16: docs/users_guide/build-html/users_guide/index.html] Error 2
make: *** [Makefile:127: all] Error 2
builder for '/nix/store/h7zflbah2x7n9zqcpfif3x3wzb12hqj2-ghc-8.4.4.drv' failed with exit code 2
cannot build derivation '/nix/store/dhc7s25szby99slfgsf3jdr60zl9v2ka-purescript-0.12.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dhc7s25szby99slfgsf3jdr60zl9v2ka-purescript-0.12.2.drv' failed
```
