From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Tue, 28 Jan 2020 10:43:01 +0000
Message-ID: <78559.rc371727692@nixpkgs.nixlore.dev>
In-Reply-To: <78559.rc371045979@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev> <78559.rc371045979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#discussion_r371727692
X-GitHub-Login: peti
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

> In this case, it appears that the package was marked unbroken, but the `hydraPlatforms` setting was not removed.

The license might be a problem, indeed. Another problem is the system dependency on `gio-unix` which `hackage2nix` cannot resolve because we have no package of that name. We should probably add an appropriate name mapping to https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs to remedy that issue. I can do that, but someone would have to tell me what that name should be mapped to, because I don't know.
