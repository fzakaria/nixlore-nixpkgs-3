From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Sat, 24 Aug 2019 08:18:59 +0000
Message-ID: <67359.rc317350032@nixpkgs.nixlore.dev>
In-Reply-To: <67359.rc317228064@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev> <67359.rc317228064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#discussion_r317350032
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -204,4 +204,10 @@ rec {
>      libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
>      platform = {};
>    };
> +
> +  # Ghcjs
> +  ghcjs = {
> +    config = "js-unknown-none-ghcjs";

@matthewbauer thanks for the review. I agree that `js-unknown-ghcjs` is better. The primary reason for choosing that is that it's already pretty close to how cabal thinks about ghcjs.

We (that includes @luite) will move ghcjs more towards a proper ghc cross compiler. @Ericson2314 will be able to supply you with some more background knowledge from ICFP I guess.

@luite *is* working on some emscripten support for ghcjs, so we may eventually interact with emscripten, however that may only work from within cabal anyway due to calling convention needs and as such never really be the same as asmjs targets. If we can make that work eventually we may need to add another target.

Note that this needs to be fixed in Nixpkgs, as we can not locally fix it via overlays, as per #65589.

input-output-hk/haskell.nix's overlay branch (input-output-hk/haskell.nix#210) will allow you to treat ghcjs like a regular cross compiler as in
```
nix build '(with import ./. { nixpkgs = ../nixpkgs; nixpkgsArgs = { crossSystem = { config = "js-unknown-ghcjs"; }; }; }; (haskell-nix.hackage-package { name = "hello"; version = "1.0.0.2"; })).components.exes.hello'
```
after removing a few more minor kinks.
