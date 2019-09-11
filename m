From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix dontRecurseIntoAttrs + add to lib + doc
Date: Wed, 11 Sep 2019 11:24:42 +0000
Message-ID: <68491.rc323188697@nixpkgs.nixlore.dev>
In-Reply-To: <68491.patch.a96f37db10fb@nixpkgs.nixlore.dev>
References: <68491@nixpkgs.nixlore.dev> <68491.patch.a96f37db10fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68491#discussion_r323188697
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -62,17 +62,17 @@ in
> [...]
> -  # Applying this to an attribute set will cause nix-env to look
> -  # inside the set for derivations.
> -  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
> +  # Make various Nix tools consider the contents of the resulting
> +  # attribute set when looking for what to build, find, etc.
> +  inherit (lib) recurseIntoAttrs;
>  
>    # This is intended to be the reverse of recurseIntoAttrs, as it is

Shouldn't this comment be moved to `lib/attrsets.nix` (and adjusted) as well?
