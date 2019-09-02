From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 10:27:20 +0000
Message-ID: <60788.rc319899454@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319766691@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319766691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319899454
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    ln -s ${mastodon-assets}/public/packs public/packs
> +
> +    for b in $(ls ${mastodon-gems}/bin/)
> +    do
> +      rm -f bin/$b
> +      ln -s ${mastodon-gems}/bin/$b bin/$b
> +    done
> +

> It seems unlikely that overwriting them with executables from the bundled environment is going to work correctly.

Can we confirm this before complicating the code? Fwiw, we can always use patchShebangs rather than doing send.
