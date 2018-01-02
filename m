From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 17:26:54 +0000
Message-ID: <33312.rc159273278@nixpkgs.nixlore.dev>
In-Reply-To: <33312.patch.7e5f37d73b1d@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.patch.7e5f37d73b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159273278
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,14 +26,29 @@ rec {
> [...]
> +  # intermediate copies being put in the nix store.
> +  filterSource = { filter, src }:
> +    let isFiltered = src ? _is-lib-filterSource;
> +    in rec {
> +      filter = if isFiltered then name: type: filter name type && src.filter name type else filter;
> +      origSrc = if isFiltered then src.origSrc else src;
> +      outPath = builtins.filterSource filter origSrc;
> +      _is-lib-filterSource = true;

Please don't use dashes in variable names.
