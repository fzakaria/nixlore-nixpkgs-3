From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: Add wireguard-related options.
Date: Mon, 01 Jul 2019 18:11:44 +0000
Message-ID: <64040.rc299159873@nixpkgs.nixlore.dev>
In-Reply-To: <64040.patch.ec073e41a0dc@nixpkgs.nixlore.dev>
References: <64040@nixpkgs.nixlore.dev> <64040.patch.ec073e41a0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64040#discussion_r299159873
X-GitHub-Login: eadwu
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

`ListenPort` takes either value between 1 and 65535 or `auto` [1]. `FwMark` takes a number between 1 and 4294967295 according to `man/systemd.netdev.xml` [2]. Also looks like it got renamed to `FirewallMark` but `FwMark` looks like it still exists [3].

[1] https://github.com/NixOS/systemd/blob/5c20aab77900f478fd380ab189787d80e4a35963/man/systemd.netdev.xml#L1254
[2] https://github.com/systemd/systemd/blob/master/man/systemd.netdev.xml#L1490
[3] https://github.com/systemd/systemd/blob/master/test/fuzz/fuzz-netdev-parser/directives.netdev#L13
