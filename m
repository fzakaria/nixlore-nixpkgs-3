From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 23 Feb 2019 10:18:04 +0000
Message-ID: <56227.rc259574218@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259574218
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -0,0 +1,199 @@
> [...]
> +    '') + ''
> +      Changing the default will cause a mass rebuild.
> +    '';
> +
> +    # Note: this can't be replaced with `apply` because we want to
> +    # keep the value as-is for references via `config.use`.
> +    extra = args.extra or (x: {});
> +  });

Can't you save half of the lines here by calling `mkMassRebuild`? (and half of the wondering whether there is a subtle difference)
