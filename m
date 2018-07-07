From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Sat, 07 Jul 2018 16:14:09 +0000
Message-ID: <40303.rc200816292@nixpkgs.nixlore.dev>
In-Reply-To: <40303.patch.16cffe7456e4@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.patch.16cffe7456e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r200816292
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -456,6 +456,12 @@ rec {
> [...]
>      addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
>  
> +    # Break documentation recursion in infinitely nested submodules.
> +    hideSubTree = elemType: elemType // {
> +      getSubOptions = prefix: {};
> +      getSubModules = null;
> +    };
> +

You can just override the description of the type (`type // { description = "custom descr"; }`) to get rid of the infinite recursion, no function in lib needed.
