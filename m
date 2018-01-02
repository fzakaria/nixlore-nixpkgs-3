From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 17:02:34 +0000
Message-ID: <33312.rc159268481@nixpkgs.nixlore.dev>
In-Reply-To: <33312.rc159267425@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.rc159267425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159268481
X-GitHub-Login: ElvishJerricco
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

Hm. Yea I suppose the only way to exhaustively check that `builtins.filterSource` can take the argument would be to actually try it and catch any thrown error; but that would defeat the point since it would evaluate the intermediate filtered sources.

I was using the assertion to avoid an error message that's difficult to debug, but you're right; I don't think it will work. But the question remains: How do we have `callCabal2nix` determine when it's appropriate to try to filter?
