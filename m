From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: Add function to create option alias that respects priority
Date: Sat, 05 Jan 2019 18:24:15 +0000
Message-ID: <53397.rc245484718@nixpkgs.nixlore.dev>
In-Reply-To: <53397.patch.f24e2d0721c9@nixpkgs.nixlore.dev>
References: <53397@nixpkgs.nixlore.dev> <53397.patch.f24e2d0721c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53397#discussion_r245484718
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -556,8 +556,21 @@ rec {
> [...]
>  
> +  # Similar to mkAliasAndWrapDefinitions but copies over the priority from the
> +  # option as well.
> +  #
> +  # If a priority is not set, it assumes a priority of 100.
> +  mkAliasAndWrapDefsWithPriority = wrap: option:
> +    let
> +      defaultPrio = 100;

This value is shared between `filterOverride` and this function. Move it out-side, next to `mkDefault`.
