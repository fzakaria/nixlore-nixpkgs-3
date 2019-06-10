From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Mon, 10 Jun 2019 20:40:49 +0000
Message-ID: <62899.rc292182330@nixpkgs.nixlore.dev>
In-Reply-To: <62899.rc291845367@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev> <62899.rc291845367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r292182330
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/patches/elmi-to-json.patch b/pkgs/development/compilers/elm/packages/patches/elmi-to-json.patch
> @@ -0,0 +1,31 @@
> [...]
> ++  - directory
> ++  - filepath
> ++  - optparse-applicative
> ++  - safe-exceptions
> ++  - text
> +   ghc-options:
> +   - -Wall
> +   - -Werror

I have an issue with `doJailbreak`. Apparently because of elmi-to-nix uses `package.yaml` and doesn't contain `.cabal` file. I dug into `haskell.lib` using repl but it seems to me there is not build in a way to deal with it so I think patch might be still the best option.

```
jailbreak-cabal: dieVerbatim: user error (jailbreak-cabal: Error Parsing: file "elmi-to-json.cabal" doesn't exist.
```
