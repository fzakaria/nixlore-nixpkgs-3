From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sat, 03 Sep 2022 14:46:23 +0000
Message-ID: <54707.c1236134381@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1236134381
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew 
> I have this in `configuration.nix`:
> 
> ```nix
> {
>   boot = {
>     tmpOnTmpfs = true;
>     tmpOnTmpfsSize = "10G";
>   };
> }
> ```
> ...
>
> The value of `size` is an option that's interpreted by the `tmpfs` filesystem driver and documented in the `tmpfs` man page. Percentage values are relative to available RAM, so `50%` allows `/tmp` to use up to 50% of your RAM.

This works for me indeed. Thanks :+1:. I was confused by [the docs for the option `tmpOnTmpfsSize`](https://search.nixos.org/options?channel=22.05&show=boot.tmpOnTmpfsSize&from=0&size=50&sort=relevance&type=packages&query=boot.tmpOnTmpfsSize). I think they are incomplete/incorrect. It is unclear what 100% means, and the option to specify size directly (as you did) is omitted. Do you agree? Should we submit a pull request for the change?
