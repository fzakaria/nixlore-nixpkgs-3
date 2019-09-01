From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 01 Sep 2019 16:32:42 +0000
Message-ID: <60788.rc319766691@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319766691
X-GitHub-Login: happy-river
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

The executables in Mastodon's `bin` directory are scripts with `/usr/bin/env ruby` shebangs which load configuration from elsewhere in the source tree before doing whatever it is they do.  It seems unlikely that overwriting them with executables from the bundled environment is going to work correctly.  I suggest:

```
    for b in $(ls ${mastodon-gems}/bin/)
    do
      if [ -f bin/$b ]; then
        sed -i 's#/usr/bin/env ruby#${mastodon-gems.wrappedRuby}/bin/ruby#g' bin/$b
      else
        ln -s ${mastodon-gems}/bin/$b bin/$b
      fi
    done
```
