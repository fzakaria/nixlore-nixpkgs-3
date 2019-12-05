From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Thu, 05 Dec 2019 14:27:46 +0000
Message-ID: <74821.rc354343124@nixpkgs.nixlore.dev>
In-Reply-To: <74821.patch.ffdd1d7d2bff@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.patch.ffdd1d7d2bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r354343124
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
> @@ -1,26 +1,27 @@
> [...]
> -		maintainers = [ stdenv.lib.maintainers.vbgl ];
> -		inherit (src.meta) homepage;
> -	};
> +  meta = {
> +    description = "Network connection library for TCP and SSL";
> +    license = stdenv.lib.licenses.isc;
> +    maintainers = with stdenv.lib.maintainers; [ alexfmpe vbgl ];
> +    inherit (ocaml.meta) platforms;

This line is not needed: `buildDunePackage` sets `meta.platforms` to this value.
