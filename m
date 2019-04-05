From: "DanielFabian" <DanielFabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Add gfxpayload
Date: Fri, 05 Apr 2019 22:07:25 +0000
Message-ID: <58027.rc272757662@nixpkgs.nixlore.dev>
In-Reply-To: <58027.rc272395440@nixpkgs.nixlore.dev>
References: <58027@nixpkgs.nixlore.dev> <58027.rc272395440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58027#discussion_r272757662
X-GitHub-Login: DanielFabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -286,17 +287,20 @@ sub GrubFs {
>      ";
>  
>      if ($font) {
> +	    my $gfxpayloadEfi = $gfxpayload ? $gfxpayload : "keep";
> +	    my $gfxpayloadBios = $gfxpayload ? $gfxpayload : "text";

tested on both EFI and BIOS. Looking good.
