From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Thu, 09 Apr 2020 08:00:13 +0000
Message-ID: <84122.rc406024407@nixpkgs.nixlore.dev>
In-Reply-To: <84122.rc405223032@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev> <84122.rc405223032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r406024407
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

the `graphToText` is fine, but the previous change that caused some weird result (`graphToDot')
