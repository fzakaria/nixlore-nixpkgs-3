From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Tue, 21 Aug 2018 08:25:21 +0000
Message-ID: <45392.rc211518340@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc211488196@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc211488196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211518340
X-GitHub-Login: dguibert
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

Maybe we should.
(btw systemd handles the [resolution of endpoints](https://github.com/systemd/systemd/blob/master/src/network/netdev/wireguard.c#L273))
