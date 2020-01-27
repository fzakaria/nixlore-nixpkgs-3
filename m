From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 01:48:31 +0000
Message-ID: <78559.rc371045979@nixpkgs.nixlore.dev>
In-Reply-To: <78559.patch.25b2c9eafe05@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev> <78559.patch.25b2c9eafe05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#discussion_r371045979
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -602,28 +602,34 @@ self: super: {
> [...]
> -    '';
> -  });
> +  bustle = pkgs.lib.pipe super.bustle [
> +    # Do not build hgettext as it is broken
> +    # https://gitlab.freedesktop.org/bustle/bustle/issues/13
> +    (bustle: bustle.override { hgettext = null; })
> +    (bustle: disableCabalFlag bustle "hgettext")
> +    (bustle: bustle.overrideAttrs (attrs: { meta = builtins.removeAttrs attrs.meta [ "hydraPlatforms" ]; }))

(*edit*: The following is incorrect.  See my next message.)

I don't know anything about `bustle`, but my guess is that `hydraPlatforms` being set to `none` is a bug in `hackage2nix`.

`hydraPlatforms` is set to `none` automatically by `hackage2nix`/`cabal2nix` when the package is marked broken.  However, the `hydraPlatforms` setting should be removed automatically when the package is marked unbroken.

In this case, it appears that the package was marked unbroken, but the `hydraPlatforms` setting was not removed.

I feel like I've seen something like this happen before, but I don't remember the underlying cause.

Maybe @peti has an idea what could be going on here?
