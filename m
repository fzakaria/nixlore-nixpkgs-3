From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 26 Jul 2019 10:12:51 +0000
Message-ID: <47764.rc307679615@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620832@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r307679615
X-GitHub-Login: rnhmjoj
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

@infinisil do you another way to add options to an existing package? This does work but `xkeyboardconfig_customizable` will be a function instead of a derivation.
