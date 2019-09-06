From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Fri, 06 Sep 2019 18:51:46 +0000
Message-ID: <56985.rc321866476@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r321866476
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  # But consider that in most cases you will not want to include files
> +  # that are not relevant for the build, such as `.nix` files, so that
> +  # input hashes do not change unnecessarily.
> +  #
> +  # If you want to combine it with other filters, use `explicitSourceFilter`
> +  # directly instead.
> +  explicitFilterSource = name: topPath: filterArgs:
> +    builtins.path {

This will benefit from calling `cleanSourceWith` so you can compose (intersect) with other filters, such as [gitignore](https://github.com/hercules-ci/gitignore/).
I suppose you've avoided that function because it wasn't always deterministic in the `name`, but that can be fixed with #67996
