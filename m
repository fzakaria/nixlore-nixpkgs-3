From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Update extraConfig example text
Date: Thu, 23 Apr 2020 14:17:32 +0000
Message-ID: <79406.rc413834682@nixpkgs.nixlore.dev>
In-Reply-To: <79406.rc413742965@nixpkgs.nixlore.dev>
References: <79406@nixpkgs.nixlore.dev> <79406.rc413742965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79406#discussion_r413834682
X-GitHub-Login: nh2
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

I was looking at that as well; my understanding from https://www.gnu.org/software/grub/manual/grub/html_node/terminal_005finput.html is that it is good because with `--append` you can say "also expose it to serial, no matter whether `gfxterm` or `console` is the main output".

I haven't actually tried that yet though, that is, I haven't checked whether the combination of `gfxterm serial` actually works as expected.
