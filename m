From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Thu, 14 Feb 2019 13:05:37 +0000
Message-ID: <50891.rc256823520@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc256812538@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc256812538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r256823520
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -32,23 +220,48 @@ with lib;
> [...]
>          tinydns-data
>        '';
> -      script = ''
> -        cd /var/lib/tinydns
> -        exec ./run
> +      reload = ''
> +        cd $ROOT
> +        ln -sf ${pkgs.writeText "tinydns-data" configTxt} data

The file `data` is merely the source input to the actual DNS database, which is constructed at the start of the service. The reason for this construction is threefold:
1. High availability. If for some reason, `nixos-rebuild` on the DNS server is not working but the database requires a change, the user can turn `data` into a separate copy, alter its content and update the database without disrupting DNS service.
2. Failover. If for some reason, the authoritative DNS server fails and a sub-ordinate DNS server (which would have received its database via some other means) is promoted, the user can turn `data` into a separate copy, etc.
3. To ensure continous service, the user must be able to recreate database while the service is running. The protocol of the database compiler mandates that the source file is in the same directory as the result, making it necessary to (at least) provide a link in the database's final location.
