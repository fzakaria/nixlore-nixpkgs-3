From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Thu, 23 Apr 2020 22:24:15 +0000
Message-ID: <85836.rc414163889@nixpkgs.nixlore.dev>
In-Reply-To: <85836.patch.4a182f9947ff@nixpkgs.nixlore.dev>
References: <85836@nixpkgs.nixlore.dev> <85836.patch.4a182f9947ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85836#discussion_r414163889
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/* $out/bin
> +
> +    substituteInPlace $out/bin/batgrep \
> +      --replace '$PAGER' '${less}/bin/less'

This is going to force pager behavior always, when the pager would otherwise not be used. Not only that, but it also disables the normal reading of the `PAGER` env var.

By that I mean, if I build bat-extras myself and run `batgrep` with my current environment, it doesn't use a pager, because I don't have any pager-related env vars set up. But with this substitution, it will completely ignore the `PAGER` env var and always use Nix-installed `less`, even if I wanted to use something else.

What we do for `bat` is just inject Nix's `less` into `PATH`, so when `bat` defaults to `less` (or when `PAGER=less`) it uses the Nix `less` (I forget why this was important but I think it works around some bug in macOS `less` combined with Bat's default options). I'm inclined to say we should just do the same here and wrap each of the bat-extras scripts such that Nix's `less` is prefixed to `PATH`. This way `PAGER=less batgrep foo` will use the same pager that `PAGER=less bat foo` uses.
