From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: default support for color emoji
Date: Thu, 22 Aug 2019 18:25:07 +0000
Message-ID: <67215.rc316823257@nixpkgs.nixlore.dev>
In-Reply-To: <67215.rc316396243@nixpkgs.nixlore.dev>
References: <67215@nixpkgs.nixlore.dev> <67215.rc316396243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67215#discussion_r316823257
X-GitHub-Login: jtojnar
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

@ttuegel in `45-generic.conf` & `60-generic.conf` in `fontconfig` package, there is `emoji` family defined.
