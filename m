From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 01 Jul 2018 11:45:55 +0000
Message-ID: <41340.c401601458@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-401601458
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity:

> angerman | The underlying issue is the following: we have `$out/lib` for each haskell library we build. However that folder is mostly useless for anything but haskell.
> angerman | However the cc-wrapper logic, puts any `$out/lib` folder of the dependencies into the NIX_CLFAGS.
> angerman | Now you end up with $pkg/lib for each haskell dependency, as well as `$pkg/lib/ghc8.4.../` that GHC forwards to the compiler/linker.
> angerman | and that overruns your limit.
> angerman | So a qhick fix is to just mutilate the haskell pkg builder, to stop it from generating `lib` folders.
angerman | The *proper* fix would be to use response-files in the cc-wrapper, so that we pass `@args-file` to `clang` or `gcc` instead of passing the flags on the command line.
domenkozar | does clang support that?
angerman | domenkozar yes, for quite a few years already, the commit was landed in clang in 2014. See https://reviews.llvm.org/D4897

See https://github.com/NixOS/nixpkgs/pull/41420#issuecomment-401601581
