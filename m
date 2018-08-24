From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Fri, 24 Aug 2018 15:10:30 +0000
Message-ID: <45392.rc212660731@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc212614542@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc212614542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r212660731
X-GitHub-Login: dguibert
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

This could be fixed by waiting `systemd-network-wait-online@${name}.service`. How could we make this unit from `systemd-network-wait-online@.service`?

The while loop could be replaced with `${config.systemd.package}/lib/systemd/systemd-networkd-wait-online -i ${name}`. If systemd-networkd is restarted, the keys are restored as expected.
