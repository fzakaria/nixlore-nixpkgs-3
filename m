From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:30:19 +0000
Message-ID: <84122.rc405223032@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405223032
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/option-usages.nix b/nixos/maintainers/option-usages.nix
> @@ -143,36 +142,33 @@ let
> [...]
> -        '') usedBy
> -      ) displayOptionsGraph;
> -
> +    concatMapStrings ({ usedBy, ... }:
> +      concatMapStrings (user: ''
> +        ${user}
> +      '') usedBy
> +    ) displayOptionsGraph;

I need to reconsider on how nixpkgs-fmt approach this syntax.
