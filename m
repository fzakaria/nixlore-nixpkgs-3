From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Wed, 14 Sep 2022 11:42:48 +0000
Message-ID: <6794.rc970695455@nixpkgs.nixlore.dev>
In-Reply-To: <6794.patch.05e8a48fb4af@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev> <6794.patch.05e8a48fb4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#discussion_r970695455
X-GitHub-Login: piegamesde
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

I'm sorry, but why the hell was this done? Please explain otherwise I am going to revert this. (Same for all other changed `check` functions)
