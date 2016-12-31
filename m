From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rename sound.enableMediaKeys to sound.mediaKeys.enable and add sound.mediaKeys.volumeStep
Date: Sat, 31 Dec 2016 04:49:18 +0000
Message-ID: <21538.rc94269089@nixpkgs.nixlore.dev>
In-Reply-To: <21538.patch.b81314a271a9@nixpkgs.nixlore.dev>
References: <21538@nixpkgs.nixlore.dev> <21538.patch.b81314a271a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21538#discussion_r94269089
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -90,17 +105,17 @@ in
>          };
>        };
>  
> -    services.actkbd = mkIf config.sound.enableMediaKeys {
> +    services.actkbd = mkIf config.sound.mediaKeys.enable {

This is wrong, perhaps a typo?
