From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: Fix pulseaudio tmpfiles structure
Date: Sun, 16 Feb 2020 20:35:23 +0000
Message-ID: <80274.rc379931347@nixpkgs.nixlore.dev>
In-Reply-To: <80274.rc379930302@nixpkgs.nixlore.dev>
References: <80274@nixpkgs.nixlore.dev> <80274.rc379930302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80274#discussion_r379931347
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -168,7 +168,8 @@ in
>      systemd.tmpfiles.rules = [
>        "d /run/gdm/.config 0711 gdm gdm -"
>      ] ++ optionals config.hardware.pulseaudio.enable [
> -      "L+ /run/gdm/.config/pulse - - - - ${pulseConfig}"
> +      "d /run/gdm/.config/pulse 0711 gdm gdm"

Omitting the age filed has the same effect as `-` according to the [man page](https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html).
Or are you referring to something else?
