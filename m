From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Wed, 14 Sep 2022 12:18:06 +0000
Message-ID: <6794.rc970730794@nixpkgs.nixlore.dev>
In-Reply-To: <6794.rc970695455@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev> <6794.rc970695455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#discussion_r970730794
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -109,24 +110,30 @@ rec {
>  
>      listOf = elemType: mkOptionType {
>        name = "list of ${elemType.name}s";
> -      check = value: isList value && all elemType.check value;
> +      check = isList;

So perhaps the solution is to stop using `type.check` externally, instead call `mergeDefinitions` with a single definition (maybe make a `checkType` wrapper around that).
