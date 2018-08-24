From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Fri, 24 Aug 2018 13:39:35 +0000
Message-ID: <45392.rc212631014@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc212614542@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc212614542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r212631014
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -201,43 +230,30 @@ let
> [...]
> -          ${concatMapStringsSep "\n" (ip:
> -            "ip address add ${ip} dev ${name}"
> -          ) values.ips}
> -
> -          wg set ${name} private-key ${privKey} ${
> -            optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}"}
> +	  # wait for ${name} to be configured
> +	  while ! networkctl status $DEVICE | grep configured 1>/dev/null; do

Could this be fixed with PartOf=systemd-networkd.service?

Also the indentation is off in a few places.
