From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 14:28:27 +0000
Message-ID: <47764.rc305620832@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305620832
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,232 @@
> [...]
> +
> +    };
> +  };
> +
> +  patchIn = pkgs: name: layout: with layout;
> +  ''
> +      # install layout files
> +      ${optionalString (compatFile   != null) "cp '${compatFile}'   'compat/${name}'"}

And if you have the motivation, after another thought it would make a whole lot more sense for this patching to happen in the xkeyboardconfig derivation directly via an `extraSymbolFiles` argument you can `.override`.
