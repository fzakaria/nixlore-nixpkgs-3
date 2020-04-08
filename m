From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:28:35 +0000
Message-ID: <84122.rc405222596@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405222596
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/option-usages.nix b/nixos/maintainers/option-usages.nix
> @@ -43,17 +43,15 @@
> [...]
> -
> -  eval = evalFun {};
> +  evalFun =
> +    { specialArgs ? { }
> +    }: import ../lib/eval-config.nix {
> +      modules = [ configuration ];
> +      inherit specialArgs;
> +    };

`import` should get expanded.
