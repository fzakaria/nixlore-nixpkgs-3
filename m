From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: fix loading of module-x11-publish
Date: Thu, 02 Aug 2018 22:24:19 +0000
Message-ID: <43610.rc207393306@nixpkgs.nixlore.dev>
In-Reply-To: <43610.patch.b7ce7d5b3f3b@nixpkgs.nixlore.dev>
References: <43610@nixpkgs.nixlore.dev> <43610.patch.b7ce7d5b3f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43610#discussion_r207393306
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -89,8 +89,10 @@ let
>            "${config.hardware.pulseaudio.package.out}/bin/pulseaudio --start"
>          }
>  
> -        # Publish access credentials in the root window.
> -        ${config.hardware.pulseaudio.package.out}/bin/pactl load-module module-x11-publish "display=$DISPLAY"
> +        # Publish access credentials in the root window if supported by PulseAudio.
> +        ${optionalString (config.hardware.pulseaudio.package == pkgs.pulseaudioFull)
> +          "${config.hardware.pulseaudio.package.out}/bin/pactl load-module module-x11-publish 'display=$DISPLAY'"

I think using `|| true` is a better solution, because this here won't work when the user has an even slighly modified pulseaudio, because then the derivations won't match.
