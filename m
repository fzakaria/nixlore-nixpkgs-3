From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 2017-05-12 -> 2018-07-13
Date: Sun, 15 Jul 2018 22:14:46 +0000
Message-ID: <43490.rc202556259@nixpkgs.nixlore.dev>
In-Reply-To: <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
References: <43490@nixpkgs.nixlore.dev> <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43490#discussion_r202556259
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
> @@ -1,43 +1,55 @@
> [...]
> +  '';
>  
> -  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig sassc optipng inkscape ];
> +  buildInputs = [ gnome3.gtk ];
>  
> -  preferLocalBuild = true;
> +  propagatedUserEnvPkgs = [ gnome-themes-standard gtk-engine-murrine ];

I just learned about `propagatedUserEnvPkgs` today, but there seems to be a movement to deprecate it: https://github.com/NixOS/nixpkgs/issues/43049. Although currently this is how all packages use `gtk-engine-murrine`, and it seems like it's needed for those, because the result isn't a binary you can just wrap.
