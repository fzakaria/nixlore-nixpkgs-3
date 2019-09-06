From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 18:20:18 +0000
Message-ID: <57123.rc321855170@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.bc61a1b6695a@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.bc61a1b6695a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321855170
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -26,7 +26,12 @@ let
>      '';
>    });
>  
> -  options = {
> +  mkOverrides = args: mkMassRebuild ({
> +    type = types.functionTo (types.lazyAttrsOf (types.uniq types.unspecified));
> +    default = super: {};

Actually I don't think we need all these new types by just not supporting setting `packageOverrides` multiple times, which is totally okay because this wasn't supported previously either. `packageOverrides`-like ways are kind of deprecated anyways too, we don't need to extend their support by giving new features. If people want to have overlay-like behavior they should use overlays, which package sets can add support for too (e.g. I'm trying to get python to support overlays right now in https://github.com/NixOS/nixpkgs/pull/67422). In addition, this type introduces yet another slightly different way of overriding packages, different from any other ways. I think we have enough ways of overriding things already, this will only make it more confusing.

So in short, I think this can be `types.uniq types.unspecified` without worry, then the controversial `functionTo` and `lazyAttrsOf` can be dropped from this PR.
