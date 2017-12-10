From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Fix splicing, again
Date: Sun, 10 Dec 2017 21:47:09 +0000
Message-ID: <32547.rc155961465@nixpkgs.nixlore.dev>
In-Reply-To: <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
References: <32547@nixpkgs.nixlore.dev> <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32547#discussion_r155961465
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -37,23 +37,21 @@ let
>        inherit name;
>        value = let
>          defaultValue = mash.${name};
> -        buildValue = buildPkgs.${name};
> -        runValue = runPkgs.${name};
> +        # `or {}` is for the non-derivation attsert splicing case, where `{}` is the identity.

So I was wrong, we did need some `or {}` for a different branch. `*Pkgs` should always evaluate to weak head normal form, so this is sufficient.
