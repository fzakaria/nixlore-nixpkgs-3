From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Mon, 20 Aug 2018 16:51:15 +0000
Message-ID: <45392.rc211332674@nixpkgs.nixlore.dev>
In-Reply-To: <45392.patch.0528816570bf@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.patch.0528816570bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211332674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -315,6 +330,29 @@ let
> [...]
> 
> +    wireguardConfig = mkOption {
> +      default = {};
> +      example = { ListenPort="auto"; };
> +      type = types.addCheck (types.attrsOf unitOption) checkWireGuard;
> +      description = ''
> +        Each attribute in this set specifies an option in the
> +        <literal>[WIREGUARD]</literal> section of the unit.  See

`[WireGuard]`
