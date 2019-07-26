From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 26 Jul 2019 14:23:35 +0000
Message-ID: <47764.rc307765816@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620832@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r307765816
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

I think this is fine, it's also how other attributes like this work
