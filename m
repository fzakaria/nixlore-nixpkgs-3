From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/boot/initrd-openvpn: New openvpn options for initrd
Date: Thu, 25 Jul 2019 08:47:34 +0000
Message-ID: <63165.rc307182089@nixpkgs.nixlore.dev>
In-Reply-To: <63165.rc296542572@nixpkgs.nixlore.dev>
References: <63165@nixpkgs.nixlore.dev> <63165.rc296542572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63165#discussion_r307182089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +    # openvpn --version would exit with 1 instead of 0
> +    boot.initrd.extraUtilsCommandsTest = ''
> +      $out/bin/openvpn --show-gateway
> +    '';
> +
> +    boot.initrd.network.postCommands = ''
> +      openvpn /etc/openvpn/ovpn-initrd-cfg.ovpn &

No, we don't.
