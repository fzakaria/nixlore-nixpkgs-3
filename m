From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Tue, 21 May 2019 00:01:18 +0000
Message-ID: <61746.rc285808537@nixpkgs.nixlore.dev>
In-Reply-To: <61746.rc285808355@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev> <61746.rc285808355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#discussion_r285808537
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -14,6 +14,39 @@ let
>        exec "$@"
>      '';
>  
> +  # https://wiki.archlinux.org/index.php/Talk:Bluetooth_headset#GDMs_pulseaudio_instance_captures_bluetooth_headset
> +  pulseConfig = pkgs.writeText "default.pa" ''
> +    #!/usr/bin/pulseaudio -nF

Does this need an executable bit? ( `writeText` doesn't do that)
