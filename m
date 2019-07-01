From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: Add wireguard-related options.
Date: Mon, 01 Jul 2019 18:13:17 +0000
Message-ID: <64040.rc299160334@nixpkgs.nixlore.dev>
In-Reply-To: <64040.patch.ec073e41a0dc@nixpkgs.nixlore.dev>
References: <64040@nixpkgs.nixlore.dev> <64040.patch.ec073e41a0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64040#discussion_r299160334
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -707,6 +769,14 @@ let
> [...]
> +          ${optionalString (def.wireguardConfig != {}) ''
> +            [WireGuard]
> +            ${attrsToSection def.wireguardConfig}
> +          ''}
> +          ${optionalString (def.wireguardConfig != {}) ''
> +            [WireGuardPeer]
> +            ${attrsToSection def.wireguardPeerConfig}
> +          ''}

If consistency matters, there should be a newline before ending the string.
