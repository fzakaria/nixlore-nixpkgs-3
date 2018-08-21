From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Tue, 21 Aug 2018 09:42:10 +0000
Message-ID: <45392.rc211543052@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc211488196@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc211488196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211543052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -182,17 +182,41 @@ let
> [...]
>      assert (values.privateKey != null) != (values.privateKeyFile != null);
> -    let privKey = if values.privateKeyFile != null then values.privateKeyFile else pkgs.writeText "wg-key" values.privateKey;
> -    in
>      nameValuePair "wireguard-${name}"
>        {
>          description = "WireGuard Tunnel - ${name}";
> -        after = [ "network.target" ];
> +        after = [ "sys-subsystem-net-devices-${name}.device" ];

I added exponential backoff for dns resolution, so it will retry failed endpoints just like openvpn:  https://github.com/systemd/systemd/blob/master/src/network/netdev/wireguard.c#L268

It make sense to not wait for dns to avoid leaking traffic.
