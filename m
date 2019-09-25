From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Wed, 25 Sep 2019 15:55:15 +0000
Message-ID: <60788.rc328205343@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319766691@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319766691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r328205343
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

As a specific example, if you overwrite `bin/rails` with the `rails` from the bundled environment, then the command `rails db:migrate` which is suggested in [the Mastodon documentation](https://docs.joinmastodon.org/administration/troubleshooting/) does not work.  It does work if you use Mastodon's `bin/rails` script with the path to Ruby patched.  My previous suggestion did not patch all the instances of `#!/usr/bin/env ruby` in the `bin` directory, so here is an improved version:

```
    sed -i 's#/usr/bin/env ruby#${mastodon-gems.wrappedRuby}/bin/ruby#g' bin/*

    for b in $(ls ${mastodon-gems}/bin/)
    do
      if [ ! -f bin/$b ]; then
        ln -s ${mastodon-gems}/bin/$b bin/$b
      fi
    done
```
