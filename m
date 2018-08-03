From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Fri, 03 Aug 2018 18:09:34 +0000
Message-ID: <23590.rc207625017@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207625017
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -60,6 +61,35 @@ in
> [...]
> +        example = literalExample "supported";
> +      };
> +
> +      description = mkOption {
> +        readOnly = true;
> +        internal = true;
> +        type = types.nullOr types.str;
> +        default = if (nixosState ? description)

Unnecessary parens
