From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Tue, 21 Aug 2018 06:14:28 +0000
Message-ID: <45392.rc211488196@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211488196
X-GitHub-Login: andir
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

shouldn't we wait for DNS/network configuration?

I am not sure what the behavior ended up being (@Mic92) within systemd.
