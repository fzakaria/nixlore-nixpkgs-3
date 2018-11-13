From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Tue, 13 Nov 2018 09:54:38 +0000
Message-ID: <48116.rc232966236@nixpkgs.nixlore.dev>
In-Reply-To: <48116.patch.39a9b865b57a@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev> <48116.patch.39a9b865b57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#discussion_r232966236
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk-icon-cache.nix b/nixos/modules/config/gtk/gtk-icon-cache.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # available. Therefore I think that it is good that the main theme
> +    # package installs a cache (although it does not completely fixes the
> +    # situation for packages installed with nix-env).
> +    #
> +    # The module solution presented here keeps the cache when there is
> +    # only one package contributing with icons to the theme. Otherwise it
> +    # rebuilds the cache taking into account the icons provided all
> +    # packages.

I think this whole comment block really belongs to the commit message (which should describe the reasons why you introduced that change) rather than here and I'd only keep the first and last paragraph here as a comment.
