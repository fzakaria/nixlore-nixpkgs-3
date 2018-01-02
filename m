From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 16:39:17 +0000
Message-ID: <33312.rc159263275@nixpkgs.nixlore.dev>
In-Reply-To: <33312.rc159257936@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.rc159257936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159263275
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,12 +26,28 @@ rec {
> [...]
> +  # intermediate copies being put in the nix store.
> +  filterSource = f: src:
> +    let isPath = builtins.typeOf src == "path";
> +    in assert isLocalSource src; rec {
> +      filter = if isPath then f else name: type: f name type && src.filter name type;
> +      origSrc = if isPath then src else src.origSrc;
> +      outPath = builtins.filterSource filter origSrc;
> +      __is-lib-filterSource = true;

Single underscore then?
