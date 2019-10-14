From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 14 Oct 2019 05:21:38 +0000
Message-ID: <60788.rc334328846@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319766691@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319766691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r334328846
X-GitHub-Login: ghost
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

I have to correct myself there: The wrappedRuby thing works, but in your code tootctl is not touched since it does not appear in mastodon-gems. I have committed a version that should fix all commands.
