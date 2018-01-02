From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 16:10:18 +0000
Message-ID: <33312.rc159256842@nixpkgs.nixlore.dev>
In-Reply-To: <33312.patch.7e5f37d73b1d@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.patch.7e5f37d73b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159256842
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,12 +26,28 @@ rec {
> [...]
> -  cleanSource = builtins.filterSource cleanSourceFilter;
> +  cleanSource = filterSource cleanSourceFilter;
> +
> +  # Like `builtins.filterSource`, except it will compose with itself,
> +  # allowing you to chain multiple calls together without any
> +  # intermediate copies being put in the nix store.
> +  filterSource = f: src:
> +    let isPath = builtins.typeOf src == "path";

Seems like it would be better to switch on `src ? __is-lib-filterSource` than `isPath`. E.g. hydra will pass in paths as `{ outPath = the-actual-path; etc. }` so this will spuriously fail here.
