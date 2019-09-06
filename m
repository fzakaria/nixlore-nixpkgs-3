From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 17:53:10 +0000
Message-ID: <57123.rc321844730@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321844730
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -291,6 +291,15 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = elemType; };
>      };
>  
> +    # Same as attrsOf, but lazy towards attribute values (at the cost of not supporting mkIf and etc)
> +    lazyAttrsOf = elemType: attrsOf elemType // {

I'm not sure if it's worth introducing this confusing and slightly module breaking type (because it makes `mkIf`, etc. not work anymore), just to add support for using the slightly deprecated `packageOverrides` as overlays. If people want overlays they can use overlays directly, if the package set they're using doesn't support this then that should be fixed there imo.
