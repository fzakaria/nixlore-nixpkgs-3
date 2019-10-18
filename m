From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 18 Oct 2019 15:38:55 +0000
Message-ID: <60788.rc336553508@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc336552070@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc336552070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336553508
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    ln -s ${mastodon-assets}/public/packs public/packs
> +
> +    for b in $(ls bin/)
> +    do
> +      if [ -f bin/$b ]; then
> +        sed -i 's#/usr/bin/env ruby#${mastodon-gems.wrappedRuby}/bin/ruby#g' bin/$b
> +      fi
> +    done

Ah, that's a much nicer solution, thanks!
