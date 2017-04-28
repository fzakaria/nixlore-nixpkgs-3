From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 28 Apr 2017 11:22:28 +0000
Message-ID: <25274.rc113905741@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc113822008@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc113822008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r113905741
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

using ``withPlugins`` in does not go against reducing weechat's closure size. If you looked at neovim's expression you will see that by default default weechat is returned. if plugins are set you wrap the returning weechat executable. The only things that changes is how you go about customizing this. The preferred way to do this is via ``.override`` function.
