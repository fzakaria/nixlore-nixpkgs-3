From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Wed, 22 Aug 2018 02:50:50 +0000
Message-ID: <45392.rc211816153@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211816153
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -201,45 +225,14 @@ let
> [...]
> -          ${concatMapStringsSep "\n" (ip:
> -            "ip address add ${ip} dev ${name}"
> -          ) values.ips}
> -
> -          wg set ${name} private-key ${privKey} ${
> -            optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}"}
> -
> +          wg set ${name} private-key ${values.privateKeyFile}

This should be wrapped in `optionalString (values.privateKeyFile != null)` to handle the use of `privateKey`
