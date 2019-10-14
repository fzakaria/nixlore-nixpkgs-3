From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 12:53:55 +0000
Message-ID: <71092.rc334467042@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#discussion_r334467042
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/arion/update b/pkgs/applications/virtualization/arion/update
> @@ -0,0 +1,47 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash
> +#!nix-shell -p cabal2nix
> +
> +#
> +# Usage ./update ~/src/arion
> +#
> +# Make sure that ~/src/arion matches the latest version on hackage.

I don't think this necessarily needs to be changed, but it might be easier for other people to run if this update script just pulled `arion` from the latest version on Hackage and used that.  Then you wouldn't need `arion` checked out locally (and have to match versions by hand).
