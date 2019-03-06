From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:12:44 +0000
Message-ID: <56985.rc263137208@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263137208
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  #
> +  # But consider that in most cases you will not want to include files
> +  # that are not relevant for the build, such as `.nix` files, so that
> +  # input hashes do not change unnecessarily.
> +  #
> +  # If you want to combine it with other filters, use `explicitSourceFilter`
> +  # directly instead.
> +  explicitFilterSource = name: topPath: filterArgs:

I have a feeling this will get confusing, `explicitFilterSource` vs `explicitSourceFilter`. How about renaming `explicitSourceFilter` -> `explicitFilter`.
