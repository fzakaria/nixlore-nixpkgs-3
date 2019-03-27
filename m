From: "DanielFabian" <DanielFabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Add gfxpayload
Date: Wed, 27 Mar 2019 19:06:40 +0000
Message-ID: <58027.rc269724830@nixpkgs.nixlore.dev>
In-Reply-To: <58027.rc269174434@nixpkgs.nixlore.dev>
References: <58027@nixpkgs.nixlore.dev> <58027.rc269174434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58027#discussion_r269724830
X-GitHub-Login: DanielFabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -286,17 +287,20 @@ sub GrubFs {
>      ";
>  
>      if ($font) {
> +	my $gfxpayloadEfi = $gfxpayload ? $gfxpayload : "keep";

yep, will do, I think this might have been a merge artifact, I'll fix it tonight.
