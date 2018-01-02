From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 16:57:33 +0000
Message-ID: <33312.rc159267425@nixpkgs.nixlore.dev>
In-Reply-To: <33312.patch.7e5f37d73b1d@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.patch.7e5f37d73b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159267425
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,12 +26,31 @@ rec {
> [...]
> +  cleanSource = filterSource cleanSourceFilter;
> +
> +  # Like `builtins.filterSource`, except it will compose with itself,
> +  # allowing you to chain multiple calls together without any
> +  # intermediate copies being put in the nix store.
> +  filterSource = f: src:
> +    let isFiltered = src ? _is-lib-filterSource;
> +    in assert isLocalSource src; rec {

Hmm what does this assertion actually gain us? `builtins.filterSource` itself will throw here. And note that `typeOf src == "path"` is not quite exhaustive, as you can call `builtins.filterSource` on, say `toString ./.` (though I'm not sure if there are actual cases where that matters)
