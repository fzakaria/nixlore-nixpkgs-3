From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Add gfxpayload
Date: Tue, 26 Mar 2019 15:44:13 +0000
Message-ID: <58027.rc269174434@nixpkgs.nixlore.dev>
In-Reply-To: <58027.patch.84ff0956a8c4@nixpkgs.nixlore.dev>
References: <58027@nixpkgs.nixlore.dev> <58027.patch.84ff0956a8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58027#discussion_r269174434
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -286,17 +287,20 @@ sub GrubFs {
>      ";
>  
>      if ($font) {
> +	my $gfxpayloadEfi = $gfxpayload ? $gfxpayload : "keep";

This should be indented
