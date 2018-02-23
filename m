From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Fri, 23 Feb 2018 10:45:09 +0000
Message-ID: <35355.rc170220537@nixpkgs.nixlore.dev>
In-Reply-To: <35355.patch.ea48c418da95@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev> <35355.patch.ea48c418da95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#discussion_r170220537
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -603,6 +603,10 @@ sub multiLineList {
>    # Enable CUPS to print documents.
>    # services.printing.enable = true;
>  
> +  # Enable sound.
> +  # sound.enable = true;
> +  # hardware.pulseaudio.enable = true;

BTW, shouldn't `hardware.pulseaudio.enable = true` imply `sound.enable = true`? Or perhaps the other way around, if we want Pulseaudio to be the default sound system.
