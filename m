From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 16:00:49 +0000
Message-ID: <24610.rc110943263@nixpkgs.nixlore.dev>
In-Reply-To: <24610.patch.8c99aab3ea4a@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.patch.8c99aab3ea4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r110943263
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -26,101 +25,143 @@ rec {
> [...]
> +    or (throw "system string has invalid number of hyphen-separated components");
> 
>    # This should revert the job done by config.guess from the gcc compiler.
> -  mkSystemFromString = s: let
> -    l = lib.splitString "-" s;
> -
> +  mkSystemFromSkeleton = { cpu
> +                         , vendor ? assert false; null # optional, but fallback too complex for here

nit: These are actually inferred below, update the comment to say so.
