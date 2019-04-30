From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: GPG Smartcard support for luks encrypted volumes in initrd
Date: Tue, 30 Apr 2019 02:20:23 +0000
Message-ID: <60372.rc279598232@nixpkgs.nixlore.dev>
In-Reply-To: <60372.patch.fe7acaf4334d@nixpkgs.nixlore.dev>
References: <60372@nixpkgs.nixlore.dev> <60372.patch.fe7acaf4334d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60372#discussion_r279598232
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -470,6 +571,37 @@ in
> [...]
>            };
>  
> +          gpgCard = mkOption {
> +            default = null;
> +            description = ''
> +              The option to use this LUKS device with a GPG encrypted luks password by the GPG Smartcard.
> +              If null (the default), GPG-Smartcard will be disabled for this device.
> +              Yubikey and GPG Card may not be used at the same time.

If you can't use yubikey and gpg card at the same time, you may want to add an assertion to `config.assertions`.
