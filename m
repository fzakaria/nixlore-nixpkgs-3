From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: ipfs: add emptyRepo option, refactor
Date: Sat, 14 Jan 2017 18:44:03 +0000
Message-ID: <21880.rc96121820@nixpkgs.nixlore.dev>
In-Reply-To: <21880.patch.a541f86f8b60@nixpkgs.nixlore.dev>
References: <21880@nixpkgs.nixlore.dev> <21880.patch.a541f86f8b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21880#discussion_r96121820
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -103,16 +111,17 @@ in
> [...]
> -          ${pkgs.su}/bin/su -s ${pkgs.bash}/bin/sh ${cfg.user} -c "${ipfs}/bin/ipfs config Addresses.Gateway ${cfg.gatewayAddress}"
> -        '';
> +      preStart = ''
> +        install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.dataDir}
> +        if [[ ! -d ${cfg.dataDir}/.ipfs ]]; then
> +          cd ${cfg.dataDir}
> +          ${pkgs.su}/bin/su -s ${pkgs.bash}/bin/sh ${cfg.user} -c \
> +             "${ipfs}/bin/ipfs init ${if cfg.emptyRepo then "-e" else ""}"

We usually use `optionalString` instead of `if … else ""` for readability: `optionalString cfg.emptyRepo "-e"`
