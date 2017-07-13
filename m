From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolved: use resolved's static resolv.conf
Date: Thu, 13 Jul 2017 13:38:07 +0000
Message-ID: <27144.rc127218253@nixpkgs.nixlore.dev>
In-Reply-To: <27144.rc126139768@nixpkgs.nixlore.dev>
References: <27144@nixpkgs.nixlore.dev> <27144.rc126139768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27144#discussion_r127218253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -223,7 +223,9 @@ in
>              '';
>  
>        } // optionalAttrs config.services.resolved.enable {
> -        "resolv.conf".source = "/run/systemd/resolve/resolv.conf";
> +        # symlink the static version of resolv.conf as recommended by upstream:
> +        # https://www.freedesktop.org/software/systemd/man/systemd-resolved.html#/etc/resolv.conf
> +        "resolv.conf".source = "${pkgs.systemd}/lib/systemd/resolv.conf";

yes makes sense.
