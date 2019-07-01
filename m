From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: Add wireguard-related options.
Date: Mon, 01 Jul 2019 18:41:28 +0000
Message-ID: <64040.rc299169997@nixpkgs.nixlore.dev>
In-Reply-To: <64040.rc299159873@nixpkgs.nixlore.dev>
References: <64040@nixpkgs.nixlore.dev> <64040.rc299159873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64040#discussion_r299169997
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -93,6 +93,28 @@ let
> [...]
> +  # do not add it to this list. The nix store is world-readable let's
> +  # refrain ourselves from providing a footgun.
> +  checkWireguard = checkUnitConfig "WireGuard" [
> +    (assertOnlyFields [
> +      "PrivateKeyFile" "ListenPort" "FwMark"
> +    ])
> +    (assertInt "ListenPort")
> +    (assertInt "FwMark")

Just corrected the PR according to your remarks regarding `ListenPort` and the extra spaces.

As for `FwMark`, it seems that the current [pinned systemd](https://github.com/NixOS/systemd/blob/nixos-v242/man/systemd.netdev.xml#L1261) is not supporting this new syntax yet.

[Edit]: I forgot the obvious: thanks for the review :)
