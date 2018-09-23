From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Factoring out unfree non-redistributable vs. unfree redistributale licenses
Date: Sun, 23 Sep 2018 18:18:05 +0000
Message-ID: <47237.rc219706959@nixpkgs.nixlore.dev>
In-Reply-To: <47237.patch.430a713dda2f@nixpkgs.nixlore.dev>
References: <47237@nixpkgs.nixlore.dev> <47237.patch.430a713dda2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47237#discussion_r219706959
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -15,8 +15,14 @@
> [...]
> +  # Attributes passed to nixpkgs. Don't build packages marked as unfree, unless
> +  # they are also marked as redistributable.
> +  # TODO: Consider adding this predicate to stdenv's check-meta for generic re-use?
> +,  nixpkgsArgs ? { config = {
> +     allowUnfree = false;
> +     allowUnfreePredicate = (p: p.meta.license.redistributable or false);
> +     inHydra = true;
> +   }; }

We could add an attribute that can go into the config called `allowUnfreeRedistributable`, that gets checked before the more generic `allowUnfree` in the evaluator:
https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/stdenv/generic/check-meta.nix#L184-L185

and has a nice warning message letting you know that you could get the pkg either by setting `allowUnfree = true` or `allowUnfreeRedistributable = true` in your `config`.  I'm not entirely sure if this is the way we want to go, since at an end-user level there's not a huge difference (it's more of a Hydra/distribution distinction), and the meta evaluator is already quite complex and heavy -- so I figured I'd open a WIP PR to see if anyone else has thoughts.
