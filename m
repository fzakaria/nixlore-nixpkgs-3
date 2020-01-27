From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 04:32:32 +0000
Message-ID: <78559.rc371061850@nixpkgs.nixlore.dev>
In-Reply-To: <78559.rc371045979@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev> <78559.rc371045979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#discussion_r371061850
X-GitHub-Login: jtojnar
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

Will be fixed in https://gitlab.freedesktop.org/bustle/bustle/merge_requests/17, I think the temporary fix is fine here.
