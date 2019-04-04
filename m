From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Add gfxpayload
Date: Thu, 04 Apr 2019 22:48:18 +0000
Message-ID: <58027.rc272395440@nixpkgs.nixlore.dev>
In-Reply-To: <58027.patch.84ff0956a8c4@nixpkgs.nixlore.dev>
References: <58027@nixpkgs.nixlore.dev> <58027.patch.84ff0956a8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58027#discussion_r272395440
X-GitHub-Login: samueldr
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

Is there anything stopping us from setting the defaults within the NixOS module instead of in the generation script? I'm thinking "just like gfxmodeEfi/gfxmodeBios", even though it's a bit inelegant.

It looks like the configuration file generated is expected to be able to be used on both EFI and Legacy boot setups concurrently. I think this assumption should be kept true as much as possible. With this change, it would be impossible to *set* the default values within the NixOS module due to how the `grub_platform` check happens at runtime in the generated config.

I think this sounds reasonable, considering how all other option's default values are described in the module.
