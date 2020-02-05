From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: make memtest work with EFI
Date: Wed, 05 Feb 2020 04:13:48 +0000
Message-ID: <78453.rc375051361@nixpkgs.nixlore.dev>
In-Reply-To: <78453.rc374404004@nixpkgs.nixlore.dev>
References: <78453@nixpkgs.nixlore.dev> <78453.rc374404004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78453#discussion_r375051361
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/memtest.nix b/nixos/modules/system/boot/loader/grub/memtest.nix
> @@ -75,19 +79,38 @@ in
> [...]
> -        throw "Memtest86+ is not supported with GRUB 1.";
> -
> -    boot.loader.grub.extraFiles."memtest.bin" = "${memtest86}/memtest.bin";
> +  config = mkMerge [
> +    (mkIf (cfg.enable && efiSupport) {
> +      assertions = [
> +        {
> +          assertion = cfg.params != [];

Fixed
