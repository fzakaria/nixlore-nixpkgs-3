From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Wed, 01 Aug 2018 00:24:19 +0000
Message-ID: <44196.rc206723279@nixpkgs.nixlore.dev>
In-Reply-To: <44196.patch.dd2962357e9b@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev> <44196.patch.dd2962357e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#discussion_r206723279
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -46,9 +46,10 @@ rec {
> [...]
>  
> -  /* `makeOverridable` takes a function from attribute set to attribute set and
> -     injects `override` attibute which can be used to override arguments of
> -     the function.
> +  /* `makeOverridable` takes a function from attribute set to attribute set, a
> +     list of expected arguments and injects `override`, `overrideWithScope` and
> +     `overrideDerivation` attibutes in the result of the function which can be
> +     used to re-call the function with an overrided set of arguments.

Also, just for the sake of completeness (this nitpick is so minor that it isn't even one), maybe add `overrideWithScope` in the output for the `nix repl` examples below.
