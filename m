From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Sun, 05 Mar 2023 22:58:10 +0000
Message-ID: <40303.rc1125750652@nixpkgs.nixlore.dev>
In-Reply-To: <40303.rc200816292@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.rc200816292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r1125750652
X-GitHub-Login: roberth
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

There's potentially a more thorough solution now, in 
 - https://github.com/NixOS/nixpkgs/pull/208227

Look for `recursive =` in `types.nix`.

cc @ncfavier
