From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 02:14:23 +0000
Message-ID: <78559.rc371048384@nixpkgs.nixlore.dev>
In-Reply-To: <78559.rc371045979@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev> <78559.rc371045979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#discussion_r371048384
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

I think I figured out what is going on here.

`bustle` has a license set as `OtherLicense`:

https://gitlab.freedesktop.org/bustle/bustle/blob/27ac836202028d1a9e4f18fff21d10aff802b04b/bustle.cabal#L8

However, bustle's actual license is some combination of LGPL and GPL:

https://gitlab.freedesktop.org/bustle/bustle/blob/27ac836202028d1a9e4f18fff21d10aff802b04b/LICENSE

`hackage2nix` sets `hydraPlatforms` to `none` by default for `OtherLicense`:

https://github.com/NixOS/cabal2nix/blob/b942b6aedd11852f6dc995bea944ca1c39ccc200/src/Distribution/Nixpkgs/Haskell/FromCabal.hs#L111

----------------------

So I think the correct solution here is to send a PR to `cabal2nix` overriding the `hdyraPlatforms` setting for `bustle`.

Here's the function this needs to be added to:

https://github.com/NixOS/cabal2nix/blob/b942b6aedd11852f6dc995bea944ca1c39ccc200/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L72-L77

@jtojnar Could you send this PR?  If you don't know Haskell, I can try to put together a PR for this.
