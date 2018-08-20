From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Mon, 20 Aug 2018 16:52:11 +0000
Message-ID: <45392.rc211332974@nixpkgs.nixlore.dev>
In-Reply-To: <45392.patch.0528816570bf@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.patch.0528816570bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211332974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -445,6 +483,23 @@ let
> [...]
> +    options = {
> +      wireguardPeerConfig = mkOption {
> +        default = {};
> +        example = { };
> +        type = types.addCheck (types.attrsOf unitOption) checkWireGuardPeer;
> +        description = ''
> +          Each attribute in this set specifies an option in the
> +          <literal>[Route]</literal> section of the unit.  See

`[WireguardPeer]`
