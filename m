From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: default support for color emoji
Date: Wed, 21 Aug 2019 20:55:47 +0000
Message-ID: <67215.rc316398307@nixpkgs.nixlore.dev>
In-Reply-To: <67215.rc316396243@nixpkgs.nixlore.dev>
References: <67215@nixpkgs.nixlore.dev> <67215.rc316396243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67215#discussion_r316398307
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -170,12 +170,16 @@ in {
> [...]
> +      cantarell-fonts
> +      dejavu_fonts
> +      noto-fonts-emoji
> +      source-code-pro # Default monospace font in 3.32
> +      source-sans-pro
>      ];
>  
> +    fonts.fontconfig.penultimate.enable = false;

It does, and it doesn't. I should probably mark this as wip since @jtojnar and I are still figuring this out. In particular people who try to use a different emoji font than the one we've configured will be stuck with this one. Thinking there should substitution rules, but I'm not too familiar with these pieces.
