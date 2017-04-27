From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Thu, 27 Apr 2017 23:06:03 +0000
Message-ID: <25274.rc113822008@nixpkgs.nixlore.dev>
In-Reply-To: <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r113822008
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -18,64 +19,92 @@ assert tclSupport -> tcl != null;
> [...]
> +        homepage = http://www.weechat.org/;
> +        description = "A fast, light and extensible chat client";
> +        license = stdenv.lib.licenses.gpl3;
> +        maintainers = with stdenv.lib.maintainers; [ lovek323 garbas the-kenny ];
> +        platforms = stdenv.lib.platforms.unix;
> +      };
> +    };
> +in weechat // {

I think more standard way to extend expressions is to rely on ``.override`` function. That means that have to specify ``withPlugins`` as argument of weechat expression.

When somebody wants to use a customized weechat they will do something like:

```nix
custom_weechat = pkgs.weechat.override {
   guileSupport = false;
   withPlugins = [ plugin1, plugin2 ];
};
```

You can check neovim expression how I did it to conditionally (when configuration is present) return wrapped and configured neovim.
