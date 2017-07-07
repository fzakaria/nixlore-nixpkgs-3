From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolved: use resolved's static resolv.conf
Date: Fri, 07 Jul 2017 23:24:53 +0000
Message-ID: <27144.rc126264165@nixpkgs.nixlore.dev>
In-Reply-To: <27144.rc126139768@nixpkgs.nixlore.dev>
References: <27144@nixpkgs.nixlore.dev> <27144.rc126139768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27144#discussion_r126264165
X-GitHub-Login: florianjacob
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

An option for *not* symlinking `/etc/resolv.conf` at all could be added, but I don't see an easy way to do this, it would need a list of programs that can manage `resolv.conf` or so, so that `resolved`'s  symlink creation can be skipped…
