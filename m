From: "marenz2569" <marenz2569@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: GPG Smartcard support for luks encrypted volumes in initrd
Date: Thu, 09 May 2019 18:27:39 +0000
Message-ID: <60372.rc282609698@nixpkgs.nixlore.dev>
In-Reply-To: <60372.rc279598232@nixpkgs.nixlore.dev>
References: <60372@nixpkgs.nixlore.dev> <60372.rc279598232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60372#discussion_r282609698
X-GitHub-Login: marenz2569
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

@artemist I have added the assertion.
