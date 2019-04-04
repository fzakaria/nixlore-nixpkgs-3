From: "DanielFabian" <DanielFabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Add gfxpayload
Date: Thu, 04 Apr 2019 22:56:34 +0000
Message-ID: <58027.rc272397127@nixpkgs.nixlore.dev>
In-Reply-To: <58027.rc272395440@nixpkgs.nixlore.dev>
References: <58027@nixpkgs.nixlore.dev> <58027.rc272395440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58027#discussion_r272397127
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

Ok, so the only way I see it being possible, is to have two top-level properties `gfxpayloadEfi` and `gfxpayloadBios` on `grub`, defaulting to `text` and `keep`, respectively. How about that?
