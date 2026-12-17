From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 17:51:04 +0000
Message-ID: <595697.rc4966600365@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.b36fa6992836@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.b36fa6992836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4966600365
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217175104.xg4ulJP5up7qXdsJAzHGNXGPLNKdu2KEK1HCe4wGHqM@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +let
> +  inherit (rustPackages_1_100) cargo rustPlatform rustc;
> +
> +  z3' = z3.overrideAttrs (prevAttrs: {
> +    version = "4.16.0";
> +    src = prevAttrs.src.override { hash = "sha256-DnhX3kxggnFmyYwXEPBsBA1rh4oor1oIJR5TMJk/jvc="; };
> +  });

we've in nixpkgs a z3 version of [5.4.3](https://search.nixos.org/packages?channel=unstable&query=z3). So would you please add a commen, why this specific version is needed and what happens, if you try the standard z3 version from nixpkgs
