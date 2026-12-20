From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weavon: init at 0.3.3
Date: Sun, 20 Dec 2026 08:38:12 +0000
Message-ID: <602159.rc4992115478@nixpkgs.nixlore.dev>
In-Reply-To: <602159.rc4916159557@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev> <602159.rc4916159557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159#discussion_r4992115478
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220083812.pGSz-LPnLSb-Ik03ToTFK79Oi6C2qY_g09k7jDhGHdw@z>

> diff --git a/pkgs/by-name/we/weavon/package.nix b/pkgs/by-name/we/weavon/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  cargoHash = "sha256-bN9hqzqZ2B6GrTUAe1hleY52cZIOqv6JtAU8wveXlNE=";
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "weavon-cli"
> +  ];
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [

We don't necessarily have to restrict tests to `--package weavon-cli`, but enabling all test would add more complexity to the package.nix.
