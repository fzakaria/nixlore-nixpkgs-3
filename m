From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Sun, 27 Dec 2026 05:26:53 +0000
Message-ID: <607101.rc5064670842@nixpkgs.nixlore.dev>
In-Reply-To: <607101.rc5057171908@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.rc5057171908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5064670842
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/pcscd.nix b/nixos/modules/system/boot/systemd/pcscd.nix
> @@ -0,0 +1,127 @@
> [...]
> +      ]
> +      ++ cfg.plugins;
> +
> +      # Reproduce the upstream smartcard.target, shipped by systemd
> +      # as an example unit rather than an installed system unit.
> +      #
> +      # Activated by systemd's smart card reader udev rules.
> +      targets.smartcard = {

You're right and that simplifies things quite a bit. Done.
