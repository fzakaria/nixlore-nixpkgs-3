From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Update extraConfig example text
Date: Thu, 23 Apr 2020 00:10:38 +0000
Message-ID: <79406.rc413416965@nixpkgs.nixlore.dev>
In-Reply-To: <79406.rc413415620@nixpkgs.nixlore.dev>
References: <79406@nixpkgs.nixlore.dev> <79406.rc413415620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79406#discussion_r413416965
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -224,7 +224,11 @@ in
>  
>        extraConfig = mkOption {
>          default = "";
> -        example = "serial; terminal_output.serial";

As far as I know `terminal_output.serial` isn't going to work.  That's what led me to writing up this change in the first place - the example didn't work when I tried it, and the grub docs indicated the syntax I replaced it with.
