From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 18 Feb 2020 03:54:59 +0000
Message-ID: <80379.c587266272@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587266272
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tbenst Here's a simple expression you can put in your nixpkgs checkout (say `mypkgs.nix`), which you can then `nix-build mypkgs.nix` to build all top-level packages with you as a maintainer (adjust the maintainer there to yourself):
>
> ```nix
> { pkgs ? import ./. {}
> , maintainer ? "infinisil"
> }: with pkgs.lib;
> filterAttrs (name: value:
>  (builtins.tryEval value).success &&
>  elem maintainers.${maintainer} (value.meta.maintainers or [])
> ) pkgs
> ```
>
> Or `nix-build mypkgs.nix -A <TAB>` to see and build individual ones

note that this will only do the top-level packages defined in `all-packages`. if you're concerned about other language frameworks, you will need to merge those attrs as well
