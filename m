From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 04:09:22 +0000
Message-ID: <78559.rc371059685@nixpkgs.nixlore.dev>
In-Reply-To: <78559.rc371045979@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev> <78559.rc371045979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#discussion_r371059685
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

Hmm, looks like it [no longer](https://gitlab.freedesktop.org/bustle/bustle/commit/dd619eecabdf4d11c14652cabc8577947eb2a294) depends on dbus-core so upstream can switch to LGPL.
