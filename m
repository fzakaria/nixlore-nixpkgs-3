From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 16:48:46 +0000
Message-ID: <57123.rc321821594@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321821594
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -356,6 +365,30 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = elemType; };
>      };
>  
> +    # A function to something mergeable (i.e., to a monoid). You
> +    # should use something else. This type is a last resort and should
> +    # only be used when there is absolutely nothing else you can do.
> +    # Most uses of this type imply bad design.
> +    functionTo = elemType: mkOptionType {

I'll try to get #44601 moving and merged so it can be used here
