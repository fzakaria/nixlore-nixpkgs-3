From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: allow setting a readable name for peers
Date: Mon, 23 Dec 2019 17:05:39 +0000
Message-ID: <71737.rc360948773@nixpkgs.nixlore.dev>
In-Reply-To: <71737.rc339288267@nixpkgs.nixlore.dev>
References: <71737@nixpkgs.nixlore.dev> <71737.rc339288267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71737#discussion_r360948773
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -231,17 +237,18 @@ let
> [...]
>    generatePeerUnit = { interfaceName, interfaceCfg, peer }:
>      let
> +      name = if peer.name != null then peer.name else peer.publicKey;
>        keyToUnitName = replaceChars
>          [ "/" "-"    " "     "+"     "="      ]
>          [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];
> -      unitName = keyToUnitName peer.publicKey;
> +      unitName = keyToUnitName name;

Testing the PR, it looks like there is no warning or error; the first peer listed with the same name "wins" and gets put into the systemd unit.
