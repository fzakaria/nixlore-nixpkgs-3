From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vim-plugins.vim-powerline: init at 2012-11-13
Date: Mon, 13 Nov 2017 19:04:56 +0000
Message-ID: <31608.rc150634211@nixpkgs.nixlore.dev>
In-Reply-To: <31608.rc150535363@nixpkgs.nixlore.dev>
References: <31608@nixpkgs.nixlore.dev> <31608.rc150535363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31608#discussion_r150634211
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -429,6 +429,20 @@ rec {
> [...]
> +      url = "https://github.com/Lokaltog/vim-powerline";
> +      rev = "09c0cea859a2e0989eea740655b35976d951a84e";
> +      sha256 = "1anndrspxciy53xpzc1sn6ydszij3riw5ijamadvw34rl30vffk6";
> +    };
> +    dependencies = [];
> +    preFixup = ''
> +      sed "s/\(let\ g:Powerline_cache_dir\ =\).*/\1\ \/var\/cache\//" \
> +        -i "$out"/share/vim-plugins/vim-powerline/plugin/Powerline.vim

This must happen at run-time (when the plugins is actually loaded) and not at build-time (in the nix-build sandbox).

In vim script this could be achieved using the following code,

```
silent !mkdir -p ~/.vim/powerline.cache > /dev/null 2>&1
```

but probably it is better to ask upstream first to implement this.
