From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 12:15:36 +0000
Message-ID: <73795.rc431070881@nixpkgs.nixlore.dev>
In-Reply-To: <73795.patch.6f8345035bf0@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev> <73795.patch.6f8345035bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#discussion_r431070881
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -1,45 +1,78 @@
> [...]
> +, dejavu_fonts
> +, autoreconfHook
>  }:
>  
>  /** Font configuration scheme
>   - ./config-compat.patch makes fontconfig try the following root configs, in order:
> -    $FONTCONFIG_FILE, /etc/fonts/${configVersion}/fonts.conf, /etc/fonts/fonts.conf
> +    $FONTCONFIG_FILE, /etc/fonts/${configVersion}/fonts.conf, ${fontconfig}/etc/fonts/fonts.conf

I think this should be `${fontconfig.out}`
