From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement permittedUnfreePackages
Date: Mon, 25 Apr 2022 14:52:27 +0000
Message-ID: <55674.c1108679501@nixpkgs.nixlore.dev>
In-Reply-To: <55674@nixpkgs.nixlore.dev>
References: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674#issuecomment-1108679501
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meanwhile, this works
> 
> ```nix
> {
> # allow ALL unfree packages
> #nixpkgs.config.allowUnfree = true;
> 
> # allow some unfree packages
> nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
>   "osu-lazer"
>   "flashplayer"
>   "vscode"
>   "cnijfilter2" # canon printer
>   "font-bh-lucidatypewriter-75dpi" # https://github.com/NixOS/nixpkgs/issues/99014
>   "corefonts"
> ];
> }
> ```
> 
> via https://discourse.nixos.org/t/cant-make-allowunfreepredicate-in-configuration-nix/10882/3

There's an issue with this approach:
Ifthe internal package splitting / wrapping of an unfree package (e.g. steam) changes, there would be another unfree package with a different name that doesn't got covered by the list.

Of course we can use something like `builtins.match` (which is what I use in my configuration), but that's ambiguous and stringy.
