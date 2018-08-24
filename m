From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Fri, 24 Aug 2018 13:43:43 +0000
Message-ID: <45392.rc212632179@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc212614885@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc212614885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r212632179
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -182,17 +182,46 @@ let
> [...]
>      assert (values.privateKey != null) != (values.privateKeyFile != null);
> -    let privKey = if values.privateKeyFile != null then values.privateKeyFile else pkgs.writeText "wg-key" values.privateKey;
> -    in
>      nameValuePair "wireguard-${name}"
>        {
>          description = "WireGuard Tunnel - ${name}";
> -        after = [ "network.target" ];
> +        after = [ "sys-subsystem-net-devices-${name}.device" "systemd-networkd-online" ];

Also use `utils.escapeSystemdPath` on name in the unit definition as systemd will escape e.g. hyphens with \x2d
