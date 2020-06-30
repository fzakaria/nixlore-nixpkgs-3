From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:49:39 +0000
Message-ID: <50891.rc447520031@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447379835@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447379835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447520031
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +        Restart = "always";
> +      };
>        preStart = ''
> -        rm -rf /var/lib/tinydns
> -        tinydns-conf tinydns tinydns /var/lib/tinydns ${config.services.tinydns.ip}
> -        cd /var/lib/tinydns/root/
> -        ln -sf ${pkgs.writeText "tinydns-data" config.services.tinydns.data} data
> +        rm -rf $ROOT

Fixed.
