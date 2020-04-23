From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Update extraConfig example text
Date: Thu, 23 Apr 2020 11:40:10 +0000
Message-ID: <79406.rc413742965@nixpkgs.nixlore.dev>
In-Reply-To: <79406.patch.929195f2c132@nixpkgs.nixlore.dev>
References: <79406@nixpkgs.nixlore.dev> <79406.patch.929195f2c132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79406#discussion_r413742965
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -224,7 +224,11 @@ in
>  
>        extraConfig = mkOption {
>          default = "";
> -        example = "serial; terminal_output.serial";
> +        example = ''
> +          serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
> +          terminal_input --append serial
> +          terminal_output --append serial

Is `terminal_input console` `terminal_output console` the default?

I usually have 
```
terminal_input serial console; terminal_output serial console
```
so I wonder abotu the `--append` here…
